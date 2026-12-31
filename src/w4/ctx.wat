(module $init
  (import "app" "init_default_context" (func $app.init_default_context))
  (import "app" "default_context_ptr" (func $app.default_context_ptr (result i32)))
  (import "app" "start_context" (func $app.start_context (param i32)))
  (import "app" "update_context" (func $app.update_context (param i32)))
  (func (export "start")
    (call $app.init_default_context)
    (call $app.start_context
      (call $app.default_context_ptr)))
  (func (export "update")
    (call $app.update_context
      (call $app.default_context_ptr))))
