<?php
namespace App;
use App\Utils\Response;
use App\Middleware\AuthMiddleware;

class Router {
  private array $routes = [];
  private array $config;
  public function __construct(array $config) { $this->config = $config; }

  public function add(string $method, string $pattern, $handler, bool $auth=false, array $roles=[]): void {
    $this->routes[] = compact('method','pattern','handler','auth','roles');
  }
  public function get($p,$h,$a=false,$r=[]){$this->add('GET',$p,$h,$a,$r);} 
  public function post($p,$h,$a=false,$r=[]){$this->add('POST',$p,$h,$a,$r);} 
  public function put($p,$h,$a=false,$r=[]){$this->add('PUT',$p,$h,$a,$r);} 
  public function patch($p,$h,$a=false,$r=[]){$this->add('PATCH',$p,$h,$a,$r);} 
  public function delete($p,$h,$a=false,$r=[]){$this->add('DELETE',$p,$h,$a,$r);} 
  public function crud(string $base, string $controller, array $rolesAuth=[]): void {
    $this->get($base, [$controller,'index'], true);
    $this->get($base.'/(\\d+)', [$controller,'show'], true);
    $this->post($base, [$controller,'create'], true, $rolesAuth);
    $this->put($base.'/(\\d+)', [$controller,'update'], true, $rolesAuth);
    $this->delete($base.'/(\\d+)', [$controller,'destroy'], true, $rolesAuth);
  }

  public function dispatch() {
    $method = $_SERVER['REQUEST_METHOD'];
    $uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
    $base = rtrim($this->config['app']['base_url'] ?? '', '/');
    if ($base && str_starts_with($uri, $base)) { $uri = substr($uri, strlen($base)); }

    foreach ($this->routes as $route) {
      if ($route['method'] !== $method) continue;
      $pattern = '#^' . $route['pattern'] . '$#';
      if (preg_match($pattern, $uri, $matches)) {
        array_shift($matches);
        $user = null;
        if ($route['auth']) {
          $user = AuthMiddleware::requireAuth($this->config, $route['roles']);
          if ($user === null) return; // response already sent
        }
        [$class, $methodName] = $route['handler'];
        $controller = new $class($this->config, $user);
        $controller->$methodName(...$matches);
        return;
      }
    }
    Response::json(['error'=>'Not found','path'=>$uri], 404);
  }
}
