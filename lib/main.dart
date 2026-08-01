import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'presentation/presentation_harness.dart';
import 'slides/slides.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Robotech Flutter Session 1',
      theme: AppTheme.themeData,
      debugShowCheckedModeBanner: false,
      home: PresentationHarness(
        slides: [
          SlideInfo(
            title: "Welcome",
            section: "Intro to Mobile Development",
            builder: const Slide1Welcome(),
          ),
          SlideInfo(
            title: "Agenda",
            section: "Intro to Mobile Development",
            builder: const Slide2Agenda(),
          ),
          SlideInfo(
            title: "Section 1 Start",
            section: "Intro to Mobile Development",
            builder: const Slide3DividerIntro(),
          ),
          SlideInfo(
            title: "What is Mobile Dev",
            section: "Intro to Mobile Development",
            builder: const Slide4MobileDevDef(),
          ),
          SlideInfo(
            title: "Before Flutter",
            section: "Intro to Mobile Development",
            builder: const Slide5BeforeFlutter(),
          ),
          SlideInfo(
            title: "Why Flutter",
            section: "Intro to Mobile Development",
            builder: const Slide6FlutterShift(),
          ),
          SlideInfo(
            title: "Everything is a Widget",
            section: "Intro to Mobile Development",
            builder: const Slide7EverythingWidget(),
          ),
          SlideInfo(
            title: "The Widget Tree",
            section: "Intro to Mobile Development",
            builder: const Slide8WidgetTree(),
          ),
          SlideInfo(
            title: "Section 2 Start",
            section: "Dart Basics",
            builder: const Slide9DividerDart(),
          ),
          SlideInfo(
            title: "Programming Statements",
            section: "Dart Basics",
            builder: const Slide10Statements(),
          ),
          SlideInfo(
            title: "Famous Data Types",
            section: "Dart Basics",
            builder: const Slide11Datatypes(),
          ),
          SlideInfo(
            title: "Game: Datatype Matcher",
            section: "Interactive Challenges",
            builder: const Slide28SortingGame(),
          ),
          SlideInfo(
            title: "Variable Declarations",
            section: "Dart Basics",
            builder: const Slide12Variables(),
          ),
          SlideInfo(
            title: "String Concatenation",
            section: "Dart Basics",
            builder: const Slide13StringConcat(),
          ),
          SlideInfo(
            title: "String Methods",
            section: "Dart Basics",
            builder: const Slide14StringMethods(),
          ),
          SlideInfo(
            title: "User Input (stdin)",
            section: "Dart Basics",
            builder: const Slide15UserInput(),
          ),
          SlideInfo(
            title: "Control Flow: If & Else",
            section: "Dart Basics",
            builder: const Slide16IfElse(),
          ),
          SlideInfo(
            title: "Control Flow: Ternary Operator",
            section: "Dart Basics",
            builder: const Slide17Ternary(),
          ),
          SlideInfo(
            title: "Control Flow: Switch Case",
            section: "Dart Basics",
            builder: const Slide18SwitchCase(),
          ),
          SlideInfo(
            title: "Loops: For Loop",
            section: "Dart Basics",
            builder: const Slide19ForLoop(),
          ),
          SlideInfo(
            title: "Loops: While & Do-While",
            section: "Dart Basics",
            builder: const Slide20WhileLoop(),
          ),
          SlideInfo(
            title: "Collections (List, Set, Map)",
            section: "Dart Basics",
            builder: const Slide21Collections(),
          ),
          SlideInfo(
            title: "Var vs Dynamic",
            section: "Dart Basics",
            builder: const Slide22VarDynamic(),
          ),
          SlideInfo(
            title: "Const vs Final",
            section: "Dart Basics",
            builder: const Slide23ConstFinal(),
          ),
          SlideInfo(
            title: "Late Keyword",
            section: "Dart Basics",
            builder: const Slide24LateKeyword(),
          ),
          SlideInfo(
            title: "Null Safety",
            section: "Dart Basics",
            builder: const Slide25NullSafety(),
          ),
          SlideInfo(
            title: "Functions & Parameters",
            section: "Dart Basics",
            builder: const Slide26Functions(),
          ),
          SlideInfo(
            title: "Asynchronous Programming",
            section: "Dart Basics",
            builder: const Slide27AsyncAwait(),
          ),
          SlideInfo(
            title: "Section 3 Start",
            section: "Object-Oriented Programming (OOP)",
            builder: const Slide26DividerOOP(),
          ),
          // --- UNIFIED OOP TOPIC (INTUITION -> APPLICATION PAIRS) ---
          SlideInfo(
            title: "Why OOP? (C++ Struct vs. Dart Class)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS202OOPPrinciples(),
          ),
          SlideInfo(
            title: "Class vs. Memory Heap (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_03ClassAndObjectConcept(),
          ),
          SlideInfo(
            title: "Simulator: Class & Heap (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_04ClassObjectSimulator(),
          ),
          SlideInfo(
            title: "Constructors Intro (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS205ConstructorsIntro(),
          ),
          SlideInfo(
            title: "Parameterized & `this` (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS206ParameterizedConstructors(),
          ),
          SlideInfo(
            title: "Simulator: Constructor Lab (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_07ConstructorLab(),
          ),
          SlideInfo(
            title: "Named Constructors (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS208NamedConstructorsConcept(),
          ),
          SlideInfo(
            title: "Simulator: Named Constructors (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_09NamedConstructorSimulator(),
          ),
          SlideInfo(
            title: "Factory Constructors (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS210FactoryConstructorsConcept(),
          ),
          SlideInfo(
            title: "Simulator: Factory Caching (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_11FactoryConstructorSimulator(),
          ),
          SlideInfo(
            title: "Concrete Methods (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS212ConcreteMethodsConcept(),
          ),
          SlideInfo(
            title: "Simulator: Method Invocation (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_13MethodInvocationSimulator(),
          ),
          SlideInfo(
            title: "OOP Pillars (IPAE)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS213bOOPPillars(),
          ),
          SlideInfo(
            title: "Upcasting vs Downcasting (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS214CastingConcept(),
          ),
          SlideInfo(
            title: "Simulator: Type Casting (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_15CastingSimulator(),
          ),
          SlideInfo(
            title: "Exception Handling (Intuition)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS216ExceptionHandlingConcept(),
          ),
          SlideInfo(
            title: "Simulator: Exception Shield (Application)",
            section: "Object-Oriented Programming (OOP)",
            builder: const SlideS2_17ExceptionSimulator(),
          ),
          SlideInfo(
            title: "Interactive Quiz",
            section: "Interactive Challenges",
            builder: const Slide29Quiz(),
          ),
          SlideInfo(
            title: "Thank You",
            section: "Conclusion",
            builder: const Slide36ThankYou(),
          ),
        ],
      ),
    );
  }
}
