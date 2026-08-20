within ElectricBraking.BaseModels;
partial model TranslationalExampleTemplate
  extends Modelica.Icons.Example;
  parameter ParameterRecords.ExperimentSettings experimentSettings
    annotation (Placement(transformation(extent={{40,-80},{60,-60}})));
  Modelica.Mechanics.Translational.Components.Mass massLoad(
    m=experimentSettings.mL,
    s(fixed=true, start=0),
    v(fixed=true, start=experimentSettings.v0))
    annotation (Placement(transformation(extent={{30,-20},{50,0}})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor heatFlowSensor
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-60,-50})));
  Modelica.Blocks.Continuous.Integrator integrator
    annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C=
        experimentSettings.Ctherm, T(fixed=true, start=293.15))
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-60,-80})));
  Modelica.Mechanics.Translational.Sensors.SpeedSensor speedSensor annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,-30})));
equation
  connect(heatFlowSensor.port_b, heatCapacitor.port)
    annotation (Line(points={{-60,-60},{-60,-70}}, color={191,0,0}));
  connect(heatFlowSensor.Q_flow, integrator.u)
    annotation (Line(points={{-49,-50},{-42,-50}}, color={0,0,127}));
  connect(massLoad.flange_a, speedSensor.flange)
    annotation (Line(points={{30,-10},{30,-20}}, color={0,127,0}));
  annotation (experiment(
      StopTime=0.5,
      Interval=1e-04,
      Tolerance=1e-06));
end TranslationalExampleTemplate;
