# *****************************************************************************
#
# File:        training_storage.ps1
#
# Description: Creates a Storage Account for training files.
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

# Get script variables.
. $PSScriptRoot\..\script_variables.ps1

# Get the public IP address of the local machine.
Write-Host "Getting the public IP address of the local machine"
$localPublicIp = Get-LocalPublicIp 

# Create a Storage Account.
Write-Host "Creating a Storage Account"

az deployment group create `
  --name "training_storage" `
  --resource-group "$resourceGroupName" `
  --template-file "training_storage.bicep" `
  --parameters "training_storage.parameters.json" `
  --parameters localIpAddress="$localPublicIp" `
               location="$location" `
               storageAccountName="$trainingStorageAccountName"
