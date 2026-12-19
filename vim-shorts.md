x / p	Cut & Paste
diw	Delete Word
ciw	Change Word
dd	Delete Line
Ctrl + r	Redo
Shift + l	Next Tab
Shift + h	Prev Tab
yy: Copy Line
yiw: Copy Word
p: Paste
o: Open new line below.
O: Open new line above.
3yy: Yanks the current line and the two lines below it
w/b:more back and forth wit class words.
(:bd) :this will Delete that buffer only that buffer.
ALT+tab :jumps apps in windows.
CTRL+tab:jumps apps in chrome.
CTRL+tab+Shift:jumps back apps in chrome.
x: removes white spaces.
ysiw: Surround word.
yss(: Surround line.
cs"': Change surround.
ds(: Delete surround.
leader+mb= Run project in java
leader+mn=Create a new java project.
leader+mr=Runs the project faster using direct maven comiler.
r:Replace what ever is under the curser.
R:Keep replaceing.
zz:Zen mode.
leader+sg:Grep.
jk or Esc+Esc: Exit terminal mode.
CTRL+p:previous
CTRL+n:next.
f+character --;:Jumps to the next instance of said charactert.
CTRL+m:Acts as the enter key.
CTRL+y:Excepts auto-correct suggestions.
gcc:To comment an line.
Vsual mode+leader+XX+Chracter :To sorround the selected text.
When nameing java projects:The Rule: Use lowercase letters and hyphens (-) instead of spaces or underscores.
ls: to list all the buffers. + :bd the number of the buffers you want to delete.
Space + d + d:Spawn penguin
Space + d + Shift+a:Remove all penguins
Ctrl + n:Select word under cursor, keep pressing to select next match.
Ctrl + Up/Ctrl + Down:Add cursor above/Add cursor below
Space + c + a:Code actionsShows available fixes and suggestions at cursor.
Space + c + r:Rename symbolRenames a variable everywhere it's used in the project.
*+cw+enter the new variable+n+.:When changing mutiple variabales at the same time("n" is to skip to the next instance).
CTRL+h/l=To move between buffers.
SHFIT+h/l=To move between files.
Leader+ha= Pins the current file like a book marks can do upto 5 file.
Alt+1/2/3/4=Can jump between the pinned files
leader+cp=color wheel.
leader+hh=file pin menu.
s in noral mode +first 2 characters:Type the first two chacteres of the word you want to jump to there is a letter that comes after press that to move there.
leader+fmg:game of life
leader+fml:make it rain
leader+cs:Opens a sidebar showing all classes, methods,and functions in the file.
(<leader>gd):Opens a full-screen git diff of every changed file side by side.
<leader>gh shows the entire git history of the current file
<leader>re — wraps selection into a new function, removes it from where it was
<leader>rv — pulls a value into a named variable
<leader>ri j does the opposite, inlines a variable back
<leader>rb — extracts a block of code
/:??????????????????????????????????????
c+f+the letter -it will clear up to it and convert to insert mode.
leader+c+f-manual auto famatting for any file type.

  Claude Code
  - <leader>ac — toggle Claude Code
  - <leader>af — focus Claude Code
  - <leader>ar — resume session
  - <leader>ab — add current buffer
  - <leader>as — send selection (visual)
  - <leader>aa / <leader>ad — accept / deny diff 

  Harpoon
  - <leader>ha — add file
  - <leader>hh — open menu
  - <M-1> <M-2> <M-3> <M-4> — jump to pinned file

  Maven / Gradle (uses mvnw / gradlew when the project has them)
  - <leader>mn — new plain Java project (prompts for name + 
  group ID)
  - <leader>mb — build & run (clean package/build →
   java -jar)
  - <leader>mr — run (exec:java / run; spring-boot:run / bootRun in Spring projects)
  - <leader>mt — test
  - <leader>mc — clean
  - <leader>mp — package JAR

  Spring Boot (<leader>j)
  - <leader>jn — new Spring project (Spring Initializr wizard: name, group, Maven/Gradle,
  Boot version, Java version, packaging, then <Tab> to mark dependencies, <CR> to create)
  - <leader>jr — run the app (spring-boot:run / bootRun)
  - <leader>jp — run with a profile (lists application-<profile>.yml files)
  - <leader>jR — run with debug port 5005 open, then <leader>ja to attach
  - <leader>jd — debug the app (breakpoints, asks for a profile)
  - <leader>ja — attach debugger to port 5005
  - <leader>js — stop the app
  - <leader>jo — show / hide the app's output
  - <leader>je — list endpoints (@GetMapping etc.), jump to one
  - <leader>jb — list beans
  - <leader>jS — all Spring symbols
  - <leader>jA — add starters to pom.xml / build.gradle (<Tab> marks several)
  - <leader>jD — dependency tree
  - <leader>jh — open requests.http for the project
  - :SpringBoot — pick Beans / RequestMappings / Annotations / Prototype (plugin's own command)
  - in application.yml / .properties: completion, hover docs, errors for unknown keys
  - gd on a ${property} in @Value jumps to it in application.yml
  - snippets: restcontroller, service, repository, entity, getmapping, postmapping,
  putmapping, deletemapping, configprops, configuration, bean, controlleradvice,
  springboottest, webmvctest, datajpatest, value, logger

  HTTP client (kulala, in .http files)
  - <leader>Rs — send request under cursor
  - <leader>Rr — replay last request
  - <leader>Rt — toggle headers / body
  - <leader>Re — pick environment
  - <leader>Rc — copy as curl, <leader>RC — paste from curl

  Database (dadbod)
  - <leader>D — toggle database UI (add a connection with A, open a query buffer)
  - <leader>S in a query buffer — run the query

  Navigation / Tools
  - <leader>cs — aerial symbol outline toggle    
  - [a / ]a — aerial prev / next symbol
  - <leader>gd — diffview open
  - <leader>gh — file git history
  - <leader>gD — diffview close
  - <leader>z — zen mode
  - <leader>tw — twilight
  - <leader>fd — cd to the folder of the file you're editing (new terminals open there)

  Editing
  - jk — exit insert mode (also works in
  terminal)
  - <Esc><Esc> — exit terminal mode
  - <C-d> — multi-cursor (vim-visual-multi)      
  - <C-↑> / <C-↓> — add cursor up / down
  - <leader>XX — surround selection (visual)     
  - <leader>cp — color picker (ccc.nvim)
  - <leader>re — extract function (visual)       
  - <leader>rv — extract variable (visual)       
  - <leader>ri — inline variable
  - <leader>rb — extract block
  - <C-\> — toggle terminal

  Fun
  - <leader>dd — hatch penguin
  - <leader>dK — cook penguin
  - <leader>dA — cook all
  - <leader>fml — make it rain
  - <leader>fmg — game of life

  Debugging (DAP) — added when lazyvim.plugins.extras.dap.core was enabled
  - <leader>db — toggle breakpoint
  - <leader>dB — breakpoint with condition
  - <leader>dc — run / continue
  - <leader>da — run with args
  - <leader>dC — run to cursor
  - <leader>dg — go to line (no execute)
  - <leader>di — step into
  - <leader>do — step out
  - <leader>dO — step over
  - <leader>dj — down stack frame
  - <leader>dk — up stack frame
  - <leader>dl — run last
  - <leader>dP — pause
  - <leader>dr — toggle REPL
  - <leader>ds — session
  - <leader>dt — terminate
  - <leader>dw — hover widgets
  - <leader>du — toggle debug UI (dap-ui)
  - <leader>de — eval expression (normal/visual)

  Test Runner (neotest; first time run :NeotestJava setup)
  - <leader>tt — run all tests in current file
  - <leader>tr — run nearest test
  - <leader>tT — run all test files
  - <leader>td — debug nearest test
  - <leader>tl — run last
  - <leader>ts — test tree / summary panel
  - <leader>to — show output, <leader>tO — output panel
  - <leader>tS — stop
  - <leader>tW — watch file (re-run on save)
  - pass / fail signs show in the gutter

  Java Test Runner (jdtls, in Java files)
  - <leader>tj — run nearest test
  - <leader>tJ — run all tests in current class
  - <leader>tp — pick a test to run

  Java (jdtls) — in Java files
  - <leader>co — organize imports
  - <leader>cxv — extract variable (normal/visual)
  - <leader>cxc — extract constant (normal/visual)
  - <leader>cxm — extract method (visual)
  - <leader>cgs — go to super implementation
  - <leader>cgS — go to test subjects
  - <leader>cf — format now
  - saving a Java file auto-formats it (google-java-format, 4-space AOSP style)
  - completion never suggests java.awt.*, com.sun.*, sun.*, jdk.* (no more java.awt.List)
  - breakpoints (<leader>db) work in test files too, then <leader>td (neotest) or <leader>tj / <leader>tJ (jdtls) to debug the test
