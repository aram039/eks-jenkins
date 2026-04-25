# #!/bin/bash
# set -e

# SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# TF_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

# # Get the IRSA role ARN from terraform
# ROLE_ARN=$(terraform -chdir="${TF_DIR}" output -raw efs_irsa_role_arn)

# if [ -z "$ROLE_ARN" ]; then
#   echo "ERROR: Could not get efs_irsa_role_arn from terraform output"
#   exit 1
# fi

# echo "Using IRSA Role ARN: ${ROLE_ARN}"

# # EFS CSI driver is installed via EKS add-on in eks.tf (aws_eks_addon.efs_csi_driver)
# # No need to install via Helm — just annotate the SA for IRSA and apply the StorageClass

# # Annotate the EFS CSI controller service account with the IRSA role
# kubectl annotate sa efs-csi-controller-sa -n kube-system \
#   eks.amazonaws.com/role-arn="${ROLE_ARN}" --overwrite

# # Apply the EFS StorageClass
# kubectl apply -f "${SCRIPT_DIR}/storageclass.yaml"

# # --- Commented out: previous Helm-based install (replaced by EKS add-on) ---
# # export ROLE_ARN
# # envsubst < "${SCRIPT_DIR}/service-accounts.yaml" | kubectl apply -f -
# #
# helm repo add aws-efs-csi-driver https://kubernetes-sigs.github.io/aws-efs-csi-driver/
#

kubectl apply -f service-accounts.yaml
helm upgrade --install aws-efs-csi-driver aws-efs-csi-driver/aws-efs-csi-driver \
  -n kube-system \
  --set controller.serviceAccount.create=false \
  --set controller.serviceAccount.name=efs-csi-controller-sa
