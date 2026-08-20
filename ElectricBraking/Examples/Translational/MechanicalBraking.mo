within ElectricBraking.Examples.Translational;
model MechanicalBraking "Friction brake"
  extends ElectricBraking.BaseModels.TranslationalExampleTemplate;
  parameter SI.Torque tau_max=40 "Max. braking torque";
  parameter SI.Force f_max=tau_max/experimentSettings.r "Max. braking Force";
  parameter SI.Force fn_max=100 "Max. brake operation force";
  parameter Real cgeo=f_max/(brake.mu_pos[1,2]*fn_max);
  Modelica.Mechanics.Translational.Components.Brake
                                                 brake(
    mu_pos=[0,0.4],                                    cgeo=cgeo,
                                                       fn_max=fn_max,
    useHeatPort=true)
    annotation (Placement(transformation(extent={{-10,-20},{-30,0}})));
  Modelica.Blocks.Sources.Step f_normalized(
    height=1,
    offset=0,
    startTime=0.1)
    annotation (Placement(transformation(extent={{10,10},{-10,30}})));
equation
  connect(f_normalized.y, brake.f_normalized)
    annotation (Line(points={{-11,20},{-20,20},{-20,1}},
                                                     color={0,0,127}));
  connect(brake.heatPort, heatFlowSensor.port_a) annotation (Line(points={{-10,-20},
          {-10,-30},{-60,-30},{-60,-40}},     color={191,0,0}));
  connect(brake.flange_a, massLoad.flange_a)
    annotation (Line(points={{-10,-10},{30,-10}},color={0,127,0}));
  annotation (experiment(
      StopTime=5,
      Interval=1e-04,
      Tolerance=1e-06));
end MechanicalBraking;
