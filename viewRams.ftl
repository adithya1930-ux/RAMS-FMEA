<!-- TOPBAR SECTION -->
<div class="topbar">
  <div class="topbar-left">
    <h2 class="brand-title">RAMS Report</h2>
  </div>
  <div class="topbar-right">
    <button class="topbar-btn" onclick="showDashboard()"> Dashboard</button>
    <button class="topbar-btn" onclick="showTable()">Table View</button>
  </div>
</div>
</br>

<style>
      
/*  Glassmorphic Topbar */
.topbar {
  position: sticky;
  top: 0;
  z-index: 50;
  background: rgba(255,255,255,0.85);
  backdrop-filter: blur(10px);
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 14px 40px;
  border-bottom: 1px solid rgba(255,255,255,0.4);
  animation: slideDown 0.6s ease-out;
}

.brand-title {
  font-family: "Poppins", sans-serif;
  font-weight: 600;
  color: #153d9d;
  font-size: 1.4rem;
}

.topbar-btn {
  background: linear-gradient(90deg, #050787ff, #050787ff);
  color: white;
  border: none;
  border-radius: 30px;
  padding: 10px 22px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}
.topbar-btn:hover {
  transform: translateY(-2px);
  background: linear-gradient(90deg, #e0e0e2ff, #e0e0e2ff);
  box-shadow: 0 5px 18px rgba(0, 0, 0, 0.2);
}

/* ✨ Fade animation */
.fade-in {
  animation: fadeIn 0.6s ease;
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}


</style>
  <div class="header_ram">
    <table>
      <tr>
        <td>RAMS number</td>
        <td><input type="text" value="${ramsOutputTitle.ramsNo!""}" style="background: white;
    color: black;" id="rams" disabled></td>
        <td>Product code:</td>
        <td colspan="3"><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.productCode!""}" disabled id="product"></td>
      </tr>
      <tr>
        <td>System: </td>
        <td><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.system!""}" disabled id="system"></td>
        <td>Sub-System:  </td>
        <td><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.subsystem!""}" disabled id="SubSystem"></td>
        <td>Sub-sub-System: </td>
        <td><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.subsubsystem!""}" disabled  id="subsubsystem"></td>
      </tr>
      <tr>
        <td>RAMS responsibility:</td>
        <td colspan="3"><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.rams!""}" disabled id="response"></td>
        <td>Date:</td>
        <td><input type="date" style="background: white;
    color: black;" value="${date!""}" disabled  id="date"></td>
      </tr>
      <tr>
        <td>Team members:</td>
        <td colspan="3"><input style="background: white;
    color: black;" type="text" value="${ramsOutputTitle.team!""}" disabled id="member"></td>
        <td>Approved by:</td>
        <#if date?has_content>
        <td><input type="text" style="background: white;
    color: black;" value="${ramsOutputTitle.approver!""}" disabled id="approver"></td>
        <#else>
          <td><input type="text" style="background: white;
    color: black;" disabled  id="approver"></td>          
        </#if>
      </tr>
    </table>
   
  </div>
  <#list ramsOutputDetails as ramsOut>
  <div class="main">
    <#if ramsOut.calculatorType == "empirical">
      <div class="expander_section">
          <div class="plus">
            <h3>Empirical Failure Rate Calculator</h3>
            
          </div>
          <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
            <div class="left">
                <table>
                  <tr>
                    <td style="width: 23rem;">Time period for observations (years):</td>
                    <td><input type="number" id="timePeriod" value="${ramsOut.int1!""}" step="0.01"></td>
                    <td>years</td>
                  </tr>
                  <tr>
                    <td style="width: 23rem;">Number of failures observed:</td>
                    <td><input type="number" id="failures" value="${ramsOut.int2!""}" step="1"></td>
                  </tr>
                  <tr colspan="2"><td><button style="display:none" id="calrms">Calculate</button></td></tr>
                </table>
            </div>
            <div class="right" id="output">
              <table>
                <tr>
                  <td>Result</td>
                  <td>Failure Rate</td>
                  <td>Equivalent MTBFs</td>
                </tr>
                <tr>
                  <td>Best estimate of failure rate</td>
                  <td>${ramsOut.out1!""} per year</td>
                  <td>${ramsOut.out2!""} hours</td>
                </tr>
                <tr>
                  <td>90% confidence interval - upper bound</td>
                  <td>${ramsOut.out3!""} per year</td>
                  <td>${ramsOut.out4!""} hours</td>
                </tr>
                <tr>
                  <td>90% confidence interval - lower bound</td>
                  <td>${ramsOut.out5!""} per year</td>
                  <td>${ramsOut.out6!""} hours</td>
                </tr>
              </table>
            </div>
          </div>
      </div>
    <#elseif ramsOut.calculatorType == "availability" >
      <div class="expander_section">
        <div class="plus">
          <h3>Availability</h3>
          
        </div>
        <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
          <div class="left">
              <table>
                <tr>
                  <td style="width: 17rem;">Failure rate:</td>
                  <td> <input type="number" id="failure" value="${ramsOut.int2!""}" step="0.001" disabled></td>
                  <td style="width: 9rem;text-align: left;">per year</td>
                </tr>
                <tr>
                  <td style="width: 17rem;">Repair time (MTTR):</td>
                  <td> <input type="number" id="repair" value="${ramsOut.int1!""}" step="1"></td>
                  <td style="width: 9rem;text-align: left;">hours</td>
                </tr>
                <tr>
                  <td style="width: 17rem;">Planned maintenance time:</td>
                  <td><input type="number" id="maintenance" value="${ramsOut.int3!""}" step="1"></td>
                  <td style="width: 9rem;text-align: left;">hours per year</td>
                </tr>
                <tr><td><button style="display:none" id="calavail">Calculate</button></td></tr>
              </table>
          </div>
          <div class="right" id="output1">
            <table>
              
              <tr>
                <td>Result</td>
                <td></td>
              </tr>
              <tr>
                <td>Availability excl. planned mtce</td>
                <td>${ramsOut.out1!""} %</td>
              </tr>
              <tr>
                <td>Availability incl. planned mtce</td>
                <td>${ramsOut.out2!""} %</td> 
              </tr>
            </table>
          </div>
        </div>
      </div>
    <#elseif ramsOut.calculatorType == "reliability" >
      <div class="expander_section">
        <div class="plus">
          <h3>Reliability</h3>
          
        </div>
        <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
          <div class="left">
              <table>
                <tr>
                  <td style="width: 17rem;">Failure rate:</td>
                  <td><input type="number" value="${ramsOut.int2!""}" id="failuresrate"  disabled></td>
                  <td style="width: 9rem;text-align: left;">per year</td>
                </tr>
                <tr>
                  <td style="width: 17rem;">Time period:</td>
                  <td><input type="number" id="time" value="${ramsOut.int1!""}" step="1"></td>
                  <td style="width: 9rem;text-align: left;">years</td>
                </tr>
                <tr><td><button style="display:none" id="calreliab">Calculate</button></td></tr>
              </table>
          </div>
          <div class="right" id="output2">
            <table>
              <tr>
                <td>Result</td>
                <td></td>
              </tr>
              <tr>
                <td>Probability of no failures</td>
                <td>${ramsOut.out1!""} %</td>
              </tr>
              <tr>
                <td>Probability of one or nore failures</td>
                <td>${ramsOut.out2!""} %</td>
              </tr>
            </table>
          </div>
        </div>
      </div>
    <#elseif ramsOut.calculatorType == "dependpro" >
    <div class="expander_section">
      <div class="plus">
        <h3>Probability of r failures in a given time period</h3>
       
      </div>
      <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
        <div class="left">
            <table>
              <tr>
                <td  style="width: 21rem;">Failure rate:</td>
                <td><input type="number" value="${ramsOut.int2!""}" id="rfailures" disabled step="0.01"></td>
              </tr>
              <tr>
                <td style="width: 21rem;">Time period:</td>
                <td><input type="number" id="rtimePeriod" value="${ramsOut.int1!""}" step="1"></td>
              </tr>
              <tr>
                <td style="width: 21rem;">Number of failures of interest r:</td>
                <td><input type="number" id="rinterest" value="${ramsOut.int3!""}" step="1"></td>
              </tr>
              <tr><td><button style="display:none" id="calpro">Calculate</button></td></tr>
            </table>
        </div>
        <div class="right" id="output4">
          <table>
            <tr>
              <td>Result</td>
              <td></td>
            </tr>
            <tr>
              <td>Probability of ${ramsOut.int1!""} failures</td>
              <td>${ramsOut.out1!""} %</td>
            </tr>
            <tr>
              <td>Probability of ${ramsOut.int1!""} or more failures</td>
              <td>${ramsOut.out2!""} %</td>
            </tr>
          </table>
        </div>
      </div>
    </div>
    <#elseif ramsOut.calculatorType == "indepro" >
    <div class="expander_section">
      <div class="plus">
        <h3>Probability of r failures in n independent events</h3>
        
      </div>
      <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
        <div class="left">
            <table>
              <tr>
                <td style="width: 21rem;">Probability of 1 failure in 1 event:</td>
                <td><input type="number" id="ifailures" value="${ramsOut.int2!""}" step="0.01"></td>
              </tr>
              <tr>
                <td style="width: 21rem;">Number of independent events n:</td>
                <td><input type="number" id="itime" value="${ramsOut.int1!""}" step="1"></td>
              </tr>
              <tr>
                <td style="width: 21rem;">Number of failures of interest r:</td>
                <td><input type="number" id="event" value="${ramsOut.int3!""}" step="1"></td>
              </tr>
              <tr><td><button style="display:none" id="calinde">Calculate</button></td></tr>
            </table>
        </div>
        <div class="right" id="output5">
          <table>
            <tr>
              <td>Result</td>
              <td></td>
            </tr>
            <tr>
              <td>Probability of ${ramsOut.int3!""} failures</td>
              <td>${ramsOut.out1!""} %</td>
            </tr>
            <tr>
              <td>Probability of ${ramsOut.int3!""} or more failures</td>
              <td>${ramsOut.out2!""} %</td>
            </tr>
          </table>
        </div>
      </div>
    </div>
    <#elseif ramsOut.calculatorType == "final" >
    <div class="expander_section">
      <div class="plus">
        <h3>Has Failure Rate Really Changed?</h3>
        
      </div>
      <div class="calculator" style="display: flex;
    align-items: center;
    justify-content: space-around;">
        <div class="left">
            <table>
              <tr>
                <td style="width: 24rem;">Old number of failures per time period:</td>
                <td><input type="number" id="RateOldPeriod" value="${ramsOut.int1!""}" step="0.01"></td>
              </tr>
              <tr>
                <td style="background:white;width: 24rem;">New number of failures per time period:</td>
                <td><input type="number" id="RateNewfailures" value="${ramsOut.int2!""}" step="1"></td>
              </tr>
              <tr><td><button style="display:none" id="calFinal">Calculate</button></td></tr>
            </table>
            
        </div>
        <div class="right" id="output6">
          <table>
            <tr>
              <td>Result</td>
              <td></td>
              
            </tr>
            <tr>
              <td>Confidence that failure rate has changed</td>
              <td>${ramsOut.out1!""} %</td>
            </tr>
          </table>
        </div>
      </div>
    </div>
    
  </div>
  </#if>
  
  </#list>
  <button style="margin:1rem;margin-bottom:2rem;"><a style="color:white" href="ReportRams.pdf?rams=${ramsOutputTitle.ramsNo}">Print Document</a></button>
<!-- 🌟 Empirical Failure Rate Chart (Curved Line + Right Axis Fixed) -->
<!-- Charts Side by Side Container -->
<div style="display:flex; flex-wrap:wrap; justify-content:space-between; gap:1rem; width:99%; margin:2rem auto;">
  
<!-- Empirical Failure Rate Chart -->
<div style="flex:1; min-width:300px; background:white; padding:1rem; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1);">
  <h3 style="text-align:center; color:#1976d2;">Failure Rate vs 90% Confidence Interval</h3>
  <canvas id="failureRateBoundsChart" height="300"></canvas>
</div>

  <div style="flex:1; min-width:300px; background:white; padding:1rem; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1);">
  <h3 style="text-align:center; color:#1976d2;">MTBF vs 90% Confidence Interval</h3>
  <canvas id="mtbfBoundsChart" height="300"></canvas>
</div>

</div><script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const ctx = document.getElementById("failureRateBoundsChart");
  if (!ctx) return;

  // Initialize variables
  let failureRate = 0;
  let lowerBound = 0;
  let upperBound = 0;

  <#list ramsOutputDetails as ramsOut>
    <#if ramsOut.calculatorType == "empirical">
      failureRate = ${ramsOut.out1!"0"};
      lowerBound = ${ramsOut.out5!"0"};
      upperBound = ${ramsOut.out3!"0"};
    </#if>
  </#list>

  // X-axis labels
  const labels = [
    'Lower Bound: ' + lowerBound,
    'Failure Rate: ' + failureRate,
    'Upper Bound: ' + upperBound
  ];

  // Y-values aligned with labels
  const dataValues = [lowerBound, failureRate, upperBound];

  new Chart(ctx, {
    data: {
      labels: labels,
      datasets: [
        {
          type: 'bar',
          label: 'Failure Metrics',
          data: dataValues,
         backgroundColor: [
            'rgba(0, 135, 93, 0.9)',    // Lower Bound
            'rgba(255, 170, 0, 0.9)',      // Failure Rate
            'rgba(246, 61, 61, 0.9)'    // Upper Bound
          ],
          borderColor: [
            'rgba(0, 135, 93, 0.9)',
            'rgba(128, 92, 0, 1)',
            'rgba(246, 61, 61, 0.9)'
          ],
          borderWidth: 2,
          borderRadius: 6
        },
        {
          type: 'line',
          label: 'Trend Line',
          data: dataValues,
          borderWidth: 3,
          borderColor: '#0d47a1',
          tension: 0.4,
          fill: false,
          pointRadius: 7,
          pointBackgroundColor: '#fff',
          pointBorderColor: '#0d47a1',
          pointBorderWidth: 3
        }
      ]
    },
    options: {
      responsive: true,
      animation: { duration: 1000, easing: 'easeInOutQuart' },
      plugins: {
        title: {
          display: true,
          text: 'Failure Rate vs 90% Confidence Interval',
          font: { size: 16, weight: 'bold' }
        },
        legend: { position: 'top' },
        tooltip: {
          callbacks: {
            // Title on tooltip
            title: function (context) {
              return context[0].label;
            },
            // Value display (Fix for mixed datasets)
            label: function (context) {
              const value = context.raw ?? context.parsed.y;
              return context.dataset.label + ': ' + value;
            }
          }
        }
      },
     scales: {
  x: {
    title: {
      display: true,
      text: 'Metrics on Confidence Interval',
      color: '#000',                // Darker text
      font: {
        size: 15,                   // Bigger
        weight: 'bold'              // Bold
      }
    },
    ticks: {
      color: '#000',
      font: {
        size: 13,
        weight: 'bold'
      }
    }
  },
  y: {
    title: {
      display: true,
      text: 'Value',
      color: '#000',
      font: {
        size: 15,
        weight: 'bold'
      }
    },
    ticks: {
      color: '#000',
      font: {
        size: 13,
        weight: 'bold'
      }
    },
    beginAtZero: true
  }
}

    }
  });
});
</script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const ctx = document.getElementById("mtbfBoundsChart");
  if (!ctx) return;

  let ramsNo = "";
  let mtbfEstimate = 0;
  let mtbfUpper = 0;
  let mtbfLower = 0;

  <#list ramsOutputDetails as ramsOut>
    <#if ramsOut.calculatorType == "empirical">
      ramsNo = "${ramsOutputTitle.ramsNo!""}";
      mtbfEstimate = ${ramsOut.out2!0};
      mtbfUpper = ${ramsOut.out4!0};
      mtbfLower = ${ramsOut.out6!0};
    </#if>
  </#list>

  // --- X-axis labels (3 positions)
  const labels = [
    ramsNo + " Lower Bound",
    ramsNo + " MTBF Estimate",
    ramsNo + " Upper Bound"
  ];

  // --- Values matching the label order
  const dataValues = [mtbfLower, mtbfEstimate, mtbfUpper];

  new Chart(ctx, {
    data: {
      labels: labels,
      datasets: [
        {
          type: 'bar',
          label: 'MTBF (hours)',
          data: dataValues,
          backgroundColor: [
            'rgba(0, 135, 93, 0.9)',    // Lower Bound
            'rgba(255, 170, 0, 0.9)',      // MTBF Estimate
            'rgba(246, 61, 61, 0.9)'    // Upper Bound
          ],
          borderColor: [
            'rgba(1, 117, 90, 1)',
            'rgba(128, 92, 0, 1)',
            'rgba(255, 0, 0, 1)'
          ],
          borderWidth: 2,
          borderRadius: 6
        },
        {
          type: 'line',
          label: 'MTBF Trend',
          data: dataValues,
          borderWidth: 3,
          borderColor: '#0d47a1',
          tension: 0.4,
          fill: false,
          pointRadius: 7,
          pointBackgroundColor: '#fff',
          pointBorderColor: '#0d47a1',
          pointBorderWidth: 3
        }
      ]
    },
    options: {
      responsive: true,
      animation: { duration: 1000, easing: 'easeInOutQuart' },
      plugins: {
        title: {
          display: true,
          text: 'MTBF vs 90% Confidence Interval',
          font: { size: 16, weight: 'bold' }
        },
        legend: { position: 'top' },
        tooltip: {
          callbacks: {
            title: function(context) {
              return context[0].label;
            },
            label: function(context) {
              const value = context.raw ?? context.parsed.y;
              return 'MTBF: ' + value + ' hours';
            }
          }
        }
      },
    scales: {
  x: {
    title: {
      display: true,
      text: '90% Confidence Interval Metrics',
      color: '#000',            // Darker
      font: { 
        size: 15,               // Bigger
        weight: 'bold'          // Bold
      }
    },
    ticks: {
      color: '#000',
      font: {
        size: 13,
        weight: 'bold'
      }
    }
  },
  y: {
    title: {
      display: true,
      text: 'MTBF (hours)',
      color: '#000',
      font: { 
        size: 15,
        weight: 'bold'
      }
    },
    ticks: {
      color: '#000',
      font: {
        size: 13,
        weight: 'bold'
      }
    },
    beginAtZero: true
  }
}
    }
  });
});
</script>


<!-- Container for two side-by-side charts -->
<div style="display:flex; justify-content:space-between; width:95%; margin:auto; gap:20px; margin-top:25px;">

  <!-- Chart 1: Failure Rates -->
  <div style="flex:1; background:white; padding:15px; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1);">
    <h3 style="text-align:center; color:#00897b; font-size:16px;">Failure Rates Vs Time Period Observations</h3>
    <canvas id="failRateChart" height="180"></canvas>
  </div>

  <!-- Chart 2: MTBF -->
  <div style="flex:1; background:white; padding:15px; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1);">
    <h3 style="text-align:center; color:#3f51b5; font-size:16px;">MTBF Vs Time Period Observations </h3>
    <canvas id="mtbfChart" height="180"></canvas>
  </div>

</div>

<!-- Reduced-size Failure Count Per Month -->
<div style="width:60%; margin:auto; background:white; padding:8px; border-radius:10px; margin-top:20px; box-shadow:0 2px 6px rgba(0,0,0,0.1);">
  <h3 style="text-align:center; color:#004aad; font-size:14px;">System Failure Count Per Month</h3>
  <canvas id="failByMonthChart" height="150"></canvas>
</div>


<#noparse>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const ctxFail = document.getElementById("failRateChart");
  const ctxMtbf = document.getElementById("mtbfChart");

  if (!ctxFail || !ctxMtbf) return;

  let dataFail = [];
  let dataMtbf = [];
  let allY = [];
</#noparse>

<#list ramsOutputDetails as ramsOut>
  <#if ramsOut.calculatorType == "empirical">

    allY.push(${ramsOut.int1!"0"});

    dataFail.push(
      { x: ${ramsOut.out1!"0"}, y: ${ramsOut.int1!"0"} },
      { x: ${ramsOut.out3!"0"}, y: ${ramsOut.int1!"0"} },
      { x: ${ramsOut.out5!"0"}, y: ${ramsOut.int1!"0"} }
    );

    dataMtbf.push(
      { x: ${ramsOut.out2!"0"}, y: ${ramsOut.int1!"0"} },
      { x: ${ramsOut.out4!"0"}, y: ${ramsOut.int1!"0"} },
      { x: ${ramsOut.out6!"0"}, y: ${ramsOut.int1!"0"} }
    );

  </#if>
</#list>

<#noparse>

  let yMin = Math.min(...allY) - 0.1;
  let yMax = Math.max(...allY) + 0.1;

  const chartOptions = (xTitle) => ({
    responsive: true,
    animation: { duration: 1200, easing: "easeOutQuart" },
    plugins: { legend: { position: "bottom" } },
    scales: {
      x: {
        beginAtZero: true,
        title: { display: true, text: xTitle,color: "#000",font: { size: 15, weight: "bold" } },
        ticks: {
        color: "#000",
        font: { size: 13, weight: "bold" }   // Bigger + bold
      },
        grid: { color: "rgba(0,0,0,0.1)", borderDash: [4, 4] }
      },
      y: {
        suggestedMin: yMin,
        suggestedMax: yMax,
        beginAtZero: false,
        title: { display: true, text: "Time Period of Observations", color: "#000",
        font: { size: 15, weight: "bold" } }, ticks: {
        color: "#000",
        font: { size: 13, weight: "bold" }
      },
        grid: { color: "rgba(0,0,0,0.1)", borderDash: [4, 4] }
      }
    }
  });

  // -----------------------------------------
  // NEW TREND LINE (MOUNTAIN CURVE + START AT 0,0)
  // -----------------------------------------
  const makeTrendLine = (points, color) => {
    let sorted = [...points].sort((a, b) => a.x - b.x);

    let curve = [{ x: 0, y: 0 }]; // ALWAYS start at (0,0)

    for (let i = 0; i < sorted.length - 1; i++) {
      let p1 = sorted[i];
      let p2 = sorted[i + 1];

      let midX = (p1.x + p2.x) / 2;

      // sag lower between two points
      let sagY = Math.min(p1.y, p2.y) - 0.5;

      curve.push(p1);
      curve.push({ x: midX, y: sagY });
    }

    curve.push(sorted[sorted.length - 1]);

    return {
      type: "line",
      data: curve,
      borderColor: color,
      borderWidth: 2,
      tension: 0.4,
      pointRadius: 0,
        fill: true
    };
  };

// ---------------- Chart 1 ----------------
new Chart(ctxFail, {
  type: "scatter",
  data: {
    datasets: [
      {
        label: "Failure Rates vs Time",
        data: dataFail,
        backgroundColor: [
          "#ffc022ff", "#ff0707ff", "#4CAF50",
          "#E91E63", "#9C27B0", "#03A9F4"
        ],
        borderColor: [
          "#968500ff", "#b40909ff", "#1B5E20",
          "#880E4F", "#4A148C", "#01579B"
        ],
        borderWidth: 2,
        pointRadius: 10,
        pointHoverRadius: 14
      },
      makeTrendLine(dataFail, "rgba(255,87,34,0.7)")
    ]
  },
  options: chartOptions("Failure Rate")
});

// ---------------- Chart 2 ----------------
new Chart(ctxMtbf, {
  type: "scatter",
  data: {
    datasets: [
      {
        label: "MTBF vs Time",
        data: dataMtbf,
        backgroundColor: [
          "#ffc022ff", "#ff0707ff", "#4CAF50",
          "#43A047", "#FB8C00", "#3949AB"
        ],
        borderColor: [
          "#968500ff", "#8a0101ff", "#1B5E20",
          "#1B5E20", "#E65100", "#1A237E"
        ],
        borderWidth: 2,
        pointRadius: 10,
        pointHoverRadius: 14
      },
      makeTrendLine(dataMtbf, "rgba(63,81,181,0.7)")
    ]
  },
  options: chartOptions("MTBF")
});


});
</script>
</#noparse>




<script>
document.addEventListener("DOMContentLoaded", function () {

  // Fixed month names
  const fullMonths = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];

  // Initialize month data
  const failureMonthData = {};
  fullMonths.forEach(m => failureMonthData[m] = 0);

  // --- FreeMarker part: loop RAMS records and count failures ---
  <#list ramsOutputDetails![] as record>
    <#if record.createdStamp??>
      <#-- Get month string -->
      <#assign monthStr = record.createdStamp?string["MMM"]>
      <#-- Count number of failures in this record (Out1..Out6) -->
      <#assign failures = 0>
      <#list 1..6 as i>
        <#assign outVal = (record["out${i}"]?number?default(0))>
        <#if outVal gt 0>
          <#assign failures = failures + 1>
        </#if>
      </#list>

      <#-- Add to JS object -->
      failureMonthData["${monthStr}"] = (failureMonthData["${monthStr}"] || 0) + ${failures};
    </#if>
  </#list>

  const months = Object.keys(failureMonthData);
  const counts = Object.values(failureMonthData);
  const totalFailures = counts.reduce((a,b) => a+b, 0);
  const maxValue = Math.max(...counts);

  const ctx = document.getElementById('failByMonthChart').getContext('2d');

  new Chart(ctx, {
    type: 'bar',
    data: {
      labels: months,
      datasets: [{
        label: 'Failure Count',
        data: counts,
        borderWidth: 2,
        backgroundColor: counts.map(v => v === maxValue && v>0 ? "rgba(255, 0, 0, 0.7)" : "rgba(255, 99, 132, 0.55)"),
        borderColor: counts.map(v => v === maxValue && v>0 ? "rgba(190, 0, 0, 1)" : "rgba(255, 99, 132, 1)")
      }]
    },
    options: {
      responsive: true,
      plugins: {
        legend: { display: false },
        tooltip: {
          callbacks: {
            <#noparse>
            label: function(context) {
              const count = context.raw;
              const percent = totalFailures>0 ? ((count/totalFailures)*100).toFixed(1) : 0;
              return `${count} failures (${percent}% of total)`;
            }
            </#noparse>
          }
        }
      },
    scales: {
  x: {
    title: { 
      display: true, 
      text: "Months",
      font: { 
        size: 13,       // Bigger title font
        weight: "bold"  // Darker/Bold
      },
      color: "#000"     // Dark black
    },
    ticks: {
      font: { 
        size: 13,       // Bigger labels
        weight: "bold"  // Darker/Bold
      },
      color: "#000"     // Dark black
    }
  },
  y: {
    beginAtZero: true,
    title: { 
      display: true, 
      text: "Failure Count",
      font: { 
        size: 13,       
        weight: "bold"  
      },
      color: "#000"
    },
    ticks: { 
      stepSize: 1,
      font: { 
        size: 13,       
        weight: "bold"  
      },
      color: "#000"
    }
  }
}

    }
  });

});
</script>


<script>
document.addEventListener("DOMContentLoaded", function() {
  const tableSection = document.querySelector('.header_ram');
  const calculators = document.querySelectorAll('.expander_section');
  const printButton = document.querySelector('button a[href^="ReportRams.pdf"]');
  const charts = document.querySelectorAll('canvas');

  // Helper to fade elements using your CSS class
  function fadeIn(el) {
    el.style.display = 'block';
    el.classList.add('fade-in');
  }

  function fadeOut(el) {
    el.classList.remove('fade-in');
    el.style.display = 'none';
  }

  function showDashboard() {
    if (tableSection) fadeOut(tableSection);
    calculators.forEach(calc => fadeOut(calc));
    if (printButton) fadeOut(printButton.parentElement);
    charts.forEach(chart => fadeIn(chart.parentElement));
  }

  function showTable() {
    if (tableSection) fadeIn(tableSection);
    calculators.forEach(calc => fadeIn(calc));
    if (printButton) fadeIn(printButton.parentElement);
    charts.forEach(chart => fadeOut(chart.parentElement));
  }

  // Initial view: Dashboard
  showDashboard();

  // Expose functions to buttons
  window.showDashboard = showDashboard;
  window.showTable = showTable;
});
</script>
