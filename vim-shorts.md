x / p	Cut & Paste
diw	Delete Word
ciw	Change Word
dd	Delete Line
Ctrl + r	Redo
Shift + l	Next Tab (buffer)
Shift + h	Prev Tab (buffer)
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
x: deletes the character under the cursor.
ysiw: Surround word.
yss(: Surround line.
cs"': Change surround.
ds(: Delete surround.
leader+mb= Run project in java
leader+mn=Create a new java project.
leader+mr=Runs the project faster using direct maven comiler.
r:Replace what ever is under the curser.
R:Keep replaceing.
zz:Centers the screen on the cursor line. (Zen mode is leader+z)
leader+sg:Grep.
jk: Exit insert mode.
Esc+Esc: Exit terminal mode. (jk does NOT work in the terminal, so typing in Claude Code isn't interrupted)
CTRL+p:previous (in the completion menu)
CTRL+n:next (in the completion menu)
f+character --;:Jumps to the next instance of said charactert.
CTRL+m:Acts as the enter key.
CTRL+y:Excepts auto-correct suggestions.
gcc:To comment an line.
Vsual mode+leader+XX+Chracter :To sorround the selected text.
When nameing java projects:The Rule: Use lowercase letters and hyphens (-) instead of spaces or underscores.
ls: to list all the buffers. + :bd the number of the buffers you want to delete.
Space + Shift+d + d:Spawn penguin
Space + Shift+d + Shift+a:Remove all penguins
Ctrl + n:Select word under cursor, keep pressing to select next match. (Ctrl + d scrolls half a page down)
Ctrl + Up/Ctrl + Down:Add cursor above/Add cursor below
Space + c + a:Code actionsShows available fixes and suggestions at cursor. (VERY IMPORTANT)
Space + c + r:Rename symbolRenames a variable everywhere it's used in the project.
*+cw+enter the new variable+n+.:When changing mutiple variabales at the same time("n" is to skip to the next instance).
CTRL+h/j/k/l=To move between split windows.
SHFIT+h/l=To move between files (buffers).
Leader+ha= Pins the current file like a book mark (pin as many as you like).
Alt+1/2/3/4=Jumps to pinned files 1-4
leader+cp=color wheel.
leader+hh=file pin menu.
s in noral mode +first 2 characters:Type the first two chacteres of the word you want to jump to there is a letter that comes after press that to move there.
leader+fmg:game of life
leader+fml:make it rain
leader+cs:Opens a sidebar showing all classes, methods,and functions in the file.
(<leader>gd):Opens a full-screen git diff of every changed file side by side. (<leader>gq closes it)
<leader>gH shows the entire git history of the current file (capital H)
<leader>re — wraps selection into a new function, removes it from where it was
<leader>rv — pulls a value into a named variable
<leader>ri j does the opposite, inlines a variable back
<leader>rb — extracts a block of code
/ — search forward (n / N jump to the next / previous match)
c+f+the letter -it will clear up to it and convert to insert mode.
leader+c+f-manual auto famatting for any file type.
<leader>rr — run the current Python file (only in Python files)
<leader>fo — open the current file in its default app (e.g. a PDF in your PDF viewer)
:e %:h/(file name) — create a file next to the file you're currently working on
:e "then type the file path if the normal way dosent work."
<leader>xx — show all errors in the project, <leader>xX — errors in this file only
<leader>cd — show the full error for this line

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
  - <leader>jh — open requests.http for the project (port read from application.properties / .yml / .yaml)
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
    (<leader>D is also the start of the penguin keys: pause after it to open the database UI)
  - <leader>S in a query buffer — run the query

  Navigation / Tools
  - <leader>cs — aerial symbol outline toggle    
  - [a / ]a — aerial prev / next symbol
  - <leader>xs — symbol list (Trouble)
  - <leader>gd — diffview open
  - <leader>gq — diffview close
  - <leader>gH — file git history (diffview)
  - <leader>gv — git diff hunks picker (jump between changed lines)
  - <leader>gD — git diff against origin
  - <leader>gh — git hunk actions menu (stage / reset / preview a hunk)
  - <leader>z — zen mode
  - <leader>tw — twilight
  - <leader>fd — cd to the folder of the file you're editing (new terminals open there)

  Editing
  - jk — exit insert mode (NOT in the terminal)
  - <Esc><Esc> — exit terminal mode
  - <C-n> — multi-cursor (vim-visual-multi)      
  - <C-↑> / <C-↓> — add cursor up / down
  - <leader>XX — surround selection (visual)     
  - <leader>cp — color picker (ccc.nvim)
  - <leader>re — extract function (visual)       
  - <leader>rv — extract variable (visual)       
  - <leader>ri — inline variable
  - <leader>rb — extract block
  - <C-\> — toggle terminal

  Fun
  - <leader>Dd — hatch penguin (capital D; lowercase <leader>d is the debugger)
  - <leader>DK — cook penguin
  - <leader>DA — cook all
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
