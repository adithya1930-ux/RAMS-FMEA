<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.

-->
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>




<#-- Apache License Notice ... (keep your original license section) -->

<!-- External Libraries -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<!-- TOPBAR SECTION -->
<div class="topbar">
  <div class="topbar-left">
    <h2 class="brand-title">DFMEA Report</h2>
  </div>
  <div class="topbar-right">
    <button class="topbar-btn" onclick="showDashboard()"> Dashboard</button>
    <button class="topbar-btn" onclick="showTable()">Table View</button>
  </div>
</div>
</br>

<!-- TABLE SECTION -->
<div id="tableSection" class="fade-in">
  <center>
    <h2><b>DESIGN</b></h2><br/>
    <h2>FAILURE MODE AND EFFECT ANALYSIS</h2><br/>
    <h2>(D-FMEA)</h2><br/>
  </center>

  <div class="flex">
    <!-- Your full DFMEA table -->
    <table class="mytable" id="firstTable">
      
<style>
        
        table {
            width: 100%;
            display: table-cell;
            border-collapse: collapse;
        }
        th, td {
            border: 2px solid black;
            padding: 8px;
            text-align: center;
            font-size: 12px;
            font-weight:bolder;
            
        }
        th {
            background-color:#153d9d;
            color:white;
        }
        .header-table td {
            font-weight: bold;
            text-align: left;
            border: none;
            padding: 5px;
        }
        .colorAdd{
            background:rgb(173, 170, 170);
        }
        .HeightSetter td{
            height:8rem;
        }
        .input{
            width:10rem;
            height:5rem;
            resize:none;
        }
        .biggerInput{
            width:40rem;
            height:5rem;
            resize:none;
        }
        .inputSize{
            width:90%;
            resize:none;
        }
       
        .input1{
            width:8rem;
            height: 9rem;
            resize:none;
        }
        textarea::-webkit-scrollbar {
            display: none; /* Hides scrollbar in WebKit browsers */
            }
        .input12{
            width:3rem;
            height: 2rem;
            resize:none;
            margin-bottom:10px;
        }
        .HeightSetter textarea{
            resize:none;
        }
        
       .flex{
        display:flex;
        flex-direction:column;
       }
       .setter{
        width:20rem
       }
       #generate{
        margin-top:1rem;
       }
       #addButton{
        width:7rem;
        height:5rem;
        margin-top:1rem;
       }
       .printbutton:hover{
        color:black;
        border:1px solid black;
        a{
            color:black !important;
        }
       }
      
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

/* 🎨 Chart Card */
.chart-card {
  background: linear-gradient(145deg, rgba(255,255,255,0.85), rgba(240,245,255,0.9));
  border-radius: 22px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.08), inset 0 0 10px rgba(255,255,255,0.2);
  backdrop-filter: blur(10px);
  padding: 35px;
  max-width: 960px;
  margin: 50px auto;
  transition: 0.4s;
}
.chart-card:hover {
  transform: scale(1.02);
}
.chart-header {
  text-align: center;
  margin-bottom: 20px;
}
.chart-gradient-text {
  background: linear-gradient(90deg, #050787ff, #050787ff);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}
.chart-wrapper {
  position: relative;
  width: 100%;
  height: clamp(320px, 45vw, 480px);
} 
/* Dashboard grid layout for 2x2 charts */
.dashboard-grid {
  display: flex;
  flex-direction: column;
  gap: 20px;
  padding: 10px 20px;
}

.dashboard-row {
  display: flex;
  gap: 20px;
  justify-content: space-between;
}

/* Smaller chart cards for grid */
.chart-card.small-card {
  flex: 1;
  max-width: 48%; /* 2 cards per row */
  padding: 25px;
  border-radius: 18px;
  box-shadow: 0 3px 8px rgba(0,0,0,0.08), inset 0 0 6px rgba(255,255,255,0.2);
}

/* Adjust chart canvas height */
.chart-wrapper {
  height: 320px; /* smaller height for compact view */
}


</style>

<div class="flex">
    <table class="mytable"  id="firstTable" >
        <tr class="detail">
            <th class="bolderHeader" colspan="3">Drawing</th>
            <#if femaOutputTitle?has_content >
            <td colspan="2"><input type="text" style="width: 10rem;height: 3rem;"  value="${femaOutputTitle.drawing!""}"/></td>
            <#else>
                <td colspan="2"><input type="text"/></td>
            </#if>
            <th colspan="3">Part Name:</th>
            <#if femaOutputTitle?has_content >
            <td colspan="5" style="padding:0px;"><input type="text" style="width: 48rem;height: 3rem;" value="${femaOutputTitle.part!""}"/></td>
            <#else>
                <td colspan="5" style="padding:0px;"><input type="text"/></td>
            </#if>
            
            <th >Rev:</th>
            <#if femaOutputTitle?has_content >
            <td colspan="2"><input type="text" style="width: 10rem;height: 3rem;" value="${femaOutputTitle.rev!""}"/></td>
            <#else>
                <td colspan="2"><input type="text"/></td>
            </#if>
            <th>DFMEA Number</th>
            <#if femaOutputTitle?has_content >
            <td colspan="2"><input style="width: 15rem;height: 3rem;" type="text" value="${femaOutputTitle.femaId!""}"/></td>
            <#else>
                <td colspan="2"><input type="text"/></td>
            </#if>
        </tr>
        <tr class="detail">
            <th colspan="3">System Subsystem Components:</th>
             <#if femaOutputTitle?has_content >
            <td colspan="2"><textarea class="input" value="${femaOutputTitle.comp}" type="text">${femaOutputTitle.comp!""}</textarea></td>
            <#else>
            <td colspan="2"><textarea class="input" type="text"></textarea></td>
            </#if>
            <th colspan="3">Design Responsibility:</th>
            <#if femaOutputTitle?has_content >
            <td colspan="5"><textarea class="biggerInput" value="${femaOutputTitle.design}"  type="text">${femaOutputTitle.design!""}</textarea></td>
            <#else>
            <td colspan="5"><textarea class="biggerInput"  type="text"></textarea></td>
            </#if>
            <th>Prepared By:<br>Approved By:</th>
            <#if femaOutputTitle?has_content >
            <td colspan="5"><textarea class="input" style="width:90%" value="" type="text">${femaOutputTitle.prepareField!""}</textarea>
            <#else>
            <td colspan="5"><textarea class="input" style="width:90%" type="text"></textarea>
            </#if>
            </td>
        </tr>
        <tr class="detail">
            <th colspan="3">Team Members</th>
            <#if femaOutputTitle?has_content >
            <td colspan="12"><textarea class="inputSize"  type="text">${femaOutputTitle.team!""}</textarea></td>
            <#else>
            <td colspan="12"><textarea class="inputSize" type="text"></textarea></td>
            </#if>
            <th>Date:</th>
            <#if femaOutputTitle?has_content >
            <td colspan="3"><input type="Date" value="${femaOutputTitle.femaDate!""}"/></td>
            <#else>
            <td colspan="3"><input type="Date"/></td>
            </#if>
        </tr> 
    
    
    
    
       <tr class="change">
            <th >Item</th>
            <th>Function</th>
            <th >Requirements</th>
            <th >Potential Failure Mode</th>
            <th >Potential Effects of Failure</th>
            <th >Severity (S)</th>
            <th >Potential Cause / Mechanism of Failure</th>
            <th>Occurrence (O)</th>
            <th >Current Design Control</th>
            <th >Detection Control</th>
            <th>Deductions (D)</th>
            <th>RPN</th>
            <th>Recommended Action</th>
            <th>Responsibility & Target Date</th>
            <th>Action Taken</th>
            <th>Severity (S)</th>
            <th>Occurrence (O)</th>
            <th>Detection (D)</th>
            <th>RPN</th>
        </tr>
        <tr>
            <th colspan="8">Function and Requirement Focus:</th>
            <th colspan="6">Design Process Focus:</th>
              <th colspan="3">Risk Mitigation Focus</th>
            <th colspan="5">Improvement Action Focus:</th>
            
        </tr>
        <tr>
            <th colspan="3">Section 1</th>
            <th colspan="3">Section 2</th>
            <th colspan="1">Section 3</th>
            <th></th>
            <th colspan="3">Section 4</th>
            <th colspan="3">Section 5</th>
            <th colspan="5">Section 6</th>
            
           
        </tr>
        <tr class="colorAdd">
            <td>What is the item that you are focusing on?</td>
            <td>What function does the item have?</td>
            <td>What are you trying to achieve (Product Requirement)?</td>
            <td>How could you get the requirements wrong (Failure Mode)?</td>
            <td>What could happen if it goes wrong (Potential Effects)?</td>
            <td>How bad would it be if it goes wrong (Severity Score)?</td>
            <td>What would need to fail in the design to cause the failure mode to occur (Potential Cause)?</td>
            <td>How likely is it to go wrong (Occurrence Score)?</td>
            <td>How could this be prevented (Prevention Control)?</td>
            <td>How will you check if the cause and/or failure mode occurs (Detection Control)?</td>
            <td>How likely are you to detect the cause or failure mode if it was defective (Detection Score)?</td>
            <td>Risk Priority Number (RPN)</td>
            <td>List of actions required to mitigate key risks identified</td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            
        </tr>
        <#if femaOutputDetails ?has_content >
        <#list femaOutputDetails as taskDetail>
        
        <tr class="HeightSetter">
            <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.item!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.functionPart!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.achieve!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.failureMode!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
           <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.potentialEffects!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.severity!""}" />            
            <#else>
                <input class="input12" type="text" id="finalValue" />            
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
                <textarea class="input1" type="text">${taskDetail.potentialCause!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
             <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.occurrence!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
                <textarea class="input1" type="text">${taskDetail.designControl!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if>
            <td rowspan="6">
            <#if taskDetail?has_content >
                <textarea class="input1" type="text">${taskDetail.detectionControl!""}</textarea></td>
            <#else>
                <textarea class="input1" type="text"></textarea></td>
            </#if></td>
             <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.detection!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.rPN!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>            
           <td rowspan="6">
            <#if taskDetail?has_content >
           <textarea class="input1" type="text">${taskDetail.action!""}</textarea></td>
            <#else>
                <textarea class="input1 setter" type="text"></textarea></td>
            </#if></td>
           <td rowspan="6">
            <#if taskDetail?has_content >
                <textarea class="input1" type="text">${taskDetail.responsibility!""}</textarea></td>
            <#else>
                <textarea class="input1 setter" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6">
            <#if taskDetail?has_content >
                <textarea class="input1" type="text">${taskDetail.actionTaken!""}</textarea></td>
            <#else>
                <textarea class="input1 setter" type="text"></textarea></td>
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.severity1!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.occurrence1!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.detection1!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
            <td rowspan="6"><#if taskDetail?has_content >
                <input class="input12" type="text" id="finalValue" value="${taskDetail.rPN1!""}" disabled/>            
            <#else>
                <input class="input12" type="text" id="finalValue" disabled/>            
            </#if></td>
        </tr>
       </#list>
       <#else>
         <tr class="HeightSetter">
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><select class="select1">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><select class="select2">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1" type="text"></textarea></td>
            <td rowspan="6"><select class="select3">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td rowspan="6"><input class="input12 result" type="text"  disabled/><button class="button_submit">Calculate</button></td>
            
            <td rowspan="6"><textarea class="input1 setter" type="text"></textarea></td>
            <td rowspan="6"><textarea class="input1 setter" type="text"></textarea></td>
            <td><textarea class="input1 setter" type="text"></textarea></td>
            <td><select class="select4">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td><select class="select5">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td><select class="select6">
                <#list 1..10 as i> 
                    <option value="${i}">${i}</option>
                </#list>  
            </select></td>
            <td><input class="input12 result2" type="text"  disabled/><button class="button_submit2">Calculate</button></td>
        </tr>
       </#if>
    </table>
    
    
    </div>
  <br/>
  <button style="margin:1rem;margin-bottom:2rem;" class="printbutton">
    <a style="color:white" href="Report.pdf?femaId=${femaOutputTitle.femaId}">Print Document</a>
  </button>
</div>

<!-- TABLE SECTION -->
<div id="tableSection" class="fade-in" style="display:none;">
  <center>
    <h2><b>DESIGN</b></h2><br/>
    <h2>FAILURE MODE AND EFFECT ANALYSIS</h2><br/>
    <h2>(D-FMEA)</h2><br/>
  </center>

  <button style="margin:1rem;margin-bottom:2rem;" class="printbutton">
    <a style="color:white" href="Report.pdf?femaId=${femaOutputTitle.femaId}">Print Document</a>
  </button>
</div>
<!-- DASHBOARD SECTION -->
<div id="dashboardSection" class="fade-in dashboard-grid">

  <!-- First Row -->
  <div class="dashboard-row">
    <!-- Chart 1: RPN Total Comparison -->
    <div class="chart-card small-card">
      <div class="chart-header">
        <h3 class="chart-title">
          <span class="chart-gradient-text">RPN Total Comparison</span>
          <small>(DFMEA: ${femaOutputTitle.femaId!""})</small>
        </h3>
      </div>
      <div class="chart-wrapper">
        <canvas id="rpnLineChart"></canvas>
      </div>
    </div>

    <!-- Chart 2: Severity Score Comparison -->
    <div class="chart-card small-card">
      <div class="chart-header">
        <h3 class="chart-title">
          <span class="chart-gradient-text">Severity Score Comparison</span>
          <small>(Section 2 vs Section 6)</small>
        </h3>
      </div>
      <div class="chart-wrapper">
        <canvas id="severityCompareChart"></canvas>
      </div>
    </div>
  </div>

  <!-- Second Row -->
  <div class="dashboard-row">
    <!-- Chart 3: Occurrence Comparison -->
    <div class="chart-card small-card">
      <div class="chart-header">
        <h3 class="chart-title">
          <span class="chart-gradient-text">Occurrence Comparison</span>
          <small>(Section 3 vs Section 6)</small>
        </h3>
      </div>
      <div class="chart-wrapper">
        <canvas id="occurrenceChart"></canvas>
      </div>
    </div>

    <!-- Chart 4: Detection Score Donut Chart -->
    <div class="chart-card small-card">
      <div class="chart-header">
        <h3 class="chart-title">
          <span class="chart-gradient-text">Detection Score Comparison</span>
          <small>(Section 4 vs Section 6)</small>
        </h3>
      </div>
      <div class="chart-wrapper">
        <canvas id="detectionDonutChart"></canvas>
      </div>
    </div>
  </div>

</div>


<!-- TOGGLE LOGIC -->
<script>
function showDashboard() {
  document.getElementById("tableSection").style.display = "none";
  document.getElementById("dashboardSection").style.display = "block";
  document.getElementById("dashboardSection").classList.add("fade-in");
}

function showTable() {
  document.getElementById("dashboardSection").style.display = "none";
  document.getElementById("tableSection").style.display = "block";
  document.getElementById("tableSection").classList.add("fade-in");
}

// Load page from Dashboard by default
window.addEventListener("DOMContentLoaded", () => {
  showDashboard();

  const fmeaId = "${femaOutputTitle.femaId!""}";
  const rpnData = [
    <#list femaOutputDetails as d>
      {
        section5: ${d.rPN?if_exists?number?default(0)},
        section6: ${d.rPN1?if_exists?number?default(0)}
      }<#if d_has_next>,</#if>
    </#list>
  ];

  if (!rpnData || rpnData.length === 0) return;

  const totalSection5 = rpnData.reduce((sum, d) => sum + (d.section5 || 0), 0);
  const totalSection6 = rpnData.reduce((sum, d) => sum + (d.section6 || 0), 0);
  const labels = ["Before (Section 5)", "After (Section 6)"];
  const values = [totalSection5, totalSection6];


  const ctx = document.getElementById("rpnLineChart").getContext("2d");

new Chart(ctx, {
  type: "line",
  data: {
    labels,
  datasets: [{
    label: "RPN Trend",
    data: values,
    borderWidth: 4,
    pointRadius: 8,
    pointBackgroundColor: "#fff",
    tension: 0.35,
        fill: { target: "origin", above: "rgba(224, 104, 104, 0.34)" },

    segment: {
      borderColor: ctx => ctx.p0DataIndex === 0 ? "rgba(234, 54, 54, 1)" : "rgba(9, 104, 3, 1)"
    },

    pointBorderColor: function(ctx) {
      return ctx.dataIndex === 0 ? "rgba(140, 0, 0, 1)" : "rgba(8, 110, 1, 1)";
    }
  }],
  },

    options: {
      responsive: true,
      maintainAspectRatio: false,
      animation: { duration: 1600, easing: "easeOutQuint" },
      plugins: {
        legend: { display: false },
        title: {
          display: true,
          text: "Total RPN Comparison for DFMEA: " + fmeaId,
          color: "#222",
          font: { size: 18, weight: "bold", family: "Poppins, sans-serif" },
        },
      },
     scales: {
  x: {
    title: {
      display: true,
      text: "Comparison Type",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  },

  y: {
    beginAtZero: true,
    title: {
      display: true,
      text: "Total RPN",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  }
},
    },
  });
});
// 🌟 SECOND CHART: Severity comparison (Section 2 vs Section 6)
const severityData = [
  <#list femaOutputDetails as d>
    {
      section2: ${d.severity?if_exists?number?default(0)},
      section6: ${d.severity1?if_exists?number?default(0)}
    }<#if d_has_next>,</#if>
  </#list>
];

if (severityData && severityData.length > 0) {
  const totalBefore = severityData.reduce((sum, d) => sum + (d.section2 || 0), 0);
  const totalAfter = severityData.reduce((sum, d) => sum + (d.section6 || 0), 0);

  const ctx2 = document.getElementById("severityCompareChart").getContext("2d");
const severityValues = [totalBefore, totalAfter];

// ✅ Static colors
const barColors = ["rgba(161, 19, 9, 0.8)", "rgba(2, 136, 138, 0.8)"];
const barHoverColors = ["rgba(250, 47, 47, 1)", "rgba(66, 202, 209, 1)"];

new Chart(ctx2, {
  type: "bar",
  data: {
    labels: ["Before (Section 2)", "After (Section 6)"],
    datasets: [{
      label: "Total Severity Score",
      data: severityValues,
      backgroundColor: barColors,
      borderRadius: 10,
      hoverBackgroundColor: barHoverColors,
    }],
  },
  options: {
    responsive: true,
    maintainAspectRatio: false,
    animation: { duration: 1500, easing: "easeOutQuart" },
    plugins: {
      legend: { display: false },
      title: {
        display: true,
        text: "Severity Comparison (Section 2 vs Section 6)",
        color: "#222",
        font: { size: 18, weight: "bold", family: "Poppins, sans-serif" },
      },
    },
   scales: {
  x: {
    title: {
      display: true,
      text: "Comparison Stage",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  },

  y: {
    beginAtZero: true,
    title: {
      display: true,
      text: "Total Severity",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  }
},
  },
});

}
window.addEventListener("DOMContentLoaded", () => {
  const occurrenceData = [
    <#list femaOutputDetails as d>
      {
        section3: ${d.occurrence?if_exists?number?default(0)},
        section6: ${d.occurrence1?if_exists?number?default(0)}
      }<#if d_has_next>,</#if>
    </#list>
  ];

  if (!occurrenceData || occurrenceData.length === 0) return;

  const totalSection3 = occurrenceData.reduce((sum, d) => sum + (d.section3 || 0), 0);
  const totalSection6 = occurrenceData.reduce((sum, d) => sum + (d.section6 || 0), 0);
  
  const labels = ["Section 3", "Section 6"];
  const values = [totalSection3, totalSection6];

  const ctx = document.getElementById("occurrenceChart").getContext("2d");
// Static colors
const barColors = ["rgba(164, 0, 0, 0.8)", "rgba(48, 136, 118, 1)"];
const hoverColors = ["rgba(241, 53, 53, 1)", "rgba(21, 212, 158, 1)"];

new Chart(ctx, {
  type: 'bar',
  data: {
    labels,
    datasets: [{
      label: 'Total Occurrence Score',
      data: values,
      backgroundColor: barColors,
      hoverBackgroundColor: hoverColors,
      borderRadius: 10,
    }]
  },
  options: {
    indexAxis: 'y', // horizontal bars
    responsive: true,
    maintainAspectRatio: false,
    animation: { duration: 1500, easing: 'easeOutQuart' },
    plugins: {
      legend: { display: false },
      title: {
        display: true,
        text: 'Occurrence Comparison (Section 3 vs Section 6)',
        color: "#222",
        font: { size: 18, weight: "bold", family: "Poppins, sans-serif" },
      }
    },
   scales: {
  x: {
    beginAtZero: true,
    title: {
      display: true,
      text: "Total Occurrence",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  },

  y: {
    title: {
      display: true,
      text: "Sections",
      color: "#000",
      font: {
        size: 15,
        weight: "bold"
      }
    },
    ticks: {
      color: "#000",
      font: {
        size: 12,
        weight: "bold"
      }
    }
  }
}

  }
});

});
window.addEventListener("DOMContentLoaded", () => {
  const detectionData = [
    <#list femaOutputDetails as d>
      {
        section4: ${d.detection?if_exists?number?default(0)},
        section6: ${d.detection1?if_exists?number?default(0)}
      }<#if d_has_next>,</#if>
    </#list>
  ];

  if (!detectionData || detectionData.length === 0) return;

  const totalSection4 = detectionData.reduce((sum, d) => sum + (d.section4 || 0), 0);
  const totalSection6 = detectionData.reduce((sum, d) => sum + (d.section6 || 0), 0);

  const labels = ["Section 4", "Section 6"];
  const values = [totalSection4, totalSection6];
// ✅ Static colors for doughnut
const colors = ["rgba(135, 51, 51, 1)", "rgba(29, 102, 67, 1)"];
const hoverColors = ["rgba(135, 51, 51, 1)", "rgba(42, 140, 96, 1)"];

const ctx = document.getElementById("detectionDonutChart").getContext("2d");
new Chart(ctx, {
  type: 'doughnut',
  data: {
    labels,
    datasets: [{
      data: values,
      backgroundColor: colors,
      hoverBackgroundColor: hoverColors,
      borderWidth: 2,
      borderColor: "#fff",
    }]
  },
  options: {
    responsive: true,
    maintainAspectRatio: false,
    animation: {
      animateRotate: true,
      duration: 1500,
      easing: "easeOutQuart"
    },
    plugins: {
      legend: {
        position: "bottom",
        labels: { font: { family: "Poppins, sans-serif", size: 14 } }
      },
      title: {
        display: true,
        text: "Detection Score Comparison (Section 4 vs Section 6)",
        color: "#222",
        font: { size: 18, weight: "bold", family: "Poppins, sans-serif" },
      },
      tooltip: {
        callbacks: {
          label: function(context) {
            return context.label + ": " + context.parsed;
          }
        }
      }
    }
  }
});

});
</script>

