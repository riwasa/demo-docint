# *****************************************************************************
#
# File:        script_variables.ps1
#
# Description: Sets variables used in other scripts.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
# 
# *****************************************************************************

# ***********************************************
# Global values.
# ***********************************************

# Azure region.
$location = "canadacentral"
$locationName = "Canada Central"

# Resource name prefix.
$resourceNamePrefix = "rim-demo-docint"
$resourceNameRawPrefix = "rimdemodocint"

# Resource Group name.
$resourceGroupName = "$($resourceNamePrefix)-rg"

# ***********************************************
# Resource values.
# ***********************************************

# Storage.
$trainingStorageAccountName = "$($resourceNameRawPrefix)trainst"

# ***********************************************
# Utility functions.
# ***********************************************

# Function to get the public IP address of the local machine.
function Get-LocalPublicIp {
  $localPublicIp = $(Invoke-RestMethod -Uri https://ipinfo.io/ip)
  return $localPublicIp
}

# Function to ask the user to enter a password for use in a resource.
function Get-Password {
  param (
    $message
  )

  $password = Read-Host "Please enter a password to use for $message" -MaskInput
  $confirmPassword = Read-Host "Please re-enter the password to confirm" -MaskInput

  if ($password -ceq $confirmPassword) {
      $password
   } else {
      Write-Host "ERROR: Passwords do not match"
      exit
  }
}
