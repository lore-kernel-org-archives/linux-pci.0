Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260268;
	b=BHxHSNjm28U5xyzKwH3kjA4+0eHmbXUiceij+xZQlsX5uALbwST2FihzeoVVHA5N1Dhp
	 Tr5XIZy+Hdb65dtPksLiNyP3KbieOAmj4n+DvhLQvfByaD3DYpj5Vzo03TSySlWgO4NaL
	 jxVvVitW/MVWNn6Z/xhsvzWz9Qqx/g0lzmFC8MTGTbH1iR8cP8r1BR5KdL52jlGccU6tC
	 yqiZmtKgPeoGkAeVwHC0HWMVNz4yGH+0GZ+SaGoCTRWl3yQEAy42pWJLkHIH3hFPkLWsx
	 pTxg/4s1k4RLPzSkwRxLRIsLstXLYfsRVDSx9kCtWJiW0CARSGZvhmocGogxn5cE2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260268;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=O71O3/7kVwrypvhob9HTDM0860zKVLIXWypzNBkj0hw=;
	b=KdR/EKBE+cGb37NHQNI8eu6DMXGHfgCVBvEZc++9TjkhquZ1SS3yAIe/EmqdqE8OZM2H
	 vN0Hu76sLK1s9Vn5mDX/3KzLlRmzdAj+d4sqD4B2tnV2oSzetmiX2a8AucXawwLwrNQjZ
	 nDPeNZ165ikfo7zbAgb5qxSmmorGlv4Zfx/QcMY/k9hHn5ZVLeXcx2WvOMkEzKkSu+ZrV
	 pnRDTGmMHskSNjJQTAn8QMaYQPMnDzwt7sukhbHqUeI9mB+O5q4Aty5RHRCA5TI04SbIm
	 3wZRWpQMFj5WjOvo+YroMsnDeArlfFq0Y51sZpjDuzvNFiyl3DxiRxcuoOj4UOvAlYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="UlZ/bCqh";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EA0C606A322;
	Thu,  3 Dec 2026 01:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UlZ/bCqh
Received: from localhost (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id CDF3C20B7166;
	Wed,  2 Dec 2026 17:10:52 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CDF3C20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796260265;
	bh=O71O3/7kVwrypvhob9HTDM0860zKVLIXWypzNBkj0hw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=UlZ/bCqh0b37etmY4ZcXCh6ATiUju1Vzrb43vw8hrZfp6JQP/vf+r8SB9S5NVrevF
	 fP0I4hM5DRkCYw3iZeeEFInH159xgW9rSQgq4U9mI+w+IuW3SJO7axJd06A5c9mTxT
	 HW4S2jH2SeEAB9kvlpJkhzDarj+qlgmlJzTpO8b8=
Date: Wed, 2 Dec 2026 17:10:49 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>, Alexey
 Kardashevskiy <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>, Catalin
 Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>, Jonathan
 Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>, Samuel Ortiz
 <sameo@rivosinc.com>, Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>, Steven Price
 <steven.price@arm.com>, Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>, Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Xu Yilun
 <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Jonathan Cameron
 <jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 kvm@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org,
 linux-tegra@vger.kernel.org, patches@lists.linux.dev,
 jacob.pan@linux.microsoft.com
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261202171049.00005214@linux.microsoft.com>
In-Reply-To: <20261125081121.379481-15-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-15-aneesh.kumar@kernel.org>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Aneesh,

On Wed, 25 Nov 2026 13:41:17 +0530
"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org> wrote:

> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the
> device and its vIOMMU use the same physical IOMMU.
> 
> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
> pointer instead of a physical IOMMU pointer, so the same comparison
> cannot be used.
> 
> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
> perform the comparison only for those vIOMMUs. All existing vIOMMUs
> select that value, so their behavior is unchanged.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  drivers/iommu/iommufd/hw_pagetable.c | 10 ++++++----
>  drivers/iommu/iommufd/viommu.c       | 11 +++++++----
>  include/linux/iommufd.h              |  5 +++++
>  3 files changed, 18 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/hw_pagetable.c
> b/drivers/iommu/iommufd/hw_pagetable.c index
> ae62db50885c..859eadf05f1d 100644 ---
> a/drivers/iommu/iommufd/hw_pagetable.c +++
> b/drivers/iommu/iommufd/hw_pagetable.c @@ -404,10 +404,12 @@ int
> iommufd_hwpt_alloc(struct iommufd_ucmd *ucmd) struct iommufd_viommu
> *viommu; 
>  		viommu = container_of(pt_obj, struct iommufd_viommu,
> obj);
> -		iommu_dev = iommufd_device_get_iommu_dev(idev);
> -		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> -			rc = -EINVAL;
> -			goto out_unlock;
> +		if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU)
> {
> +			iommu_dev =
> iommufd_device_get_iommu_dev(idev);
> +			if (!iommu_dev || viommu->iommu_dev !=
> iommu_dev) {
> +				rc = -EINVAL;
> +				goto out_unlock;
> +			}
>  		}
>  		hwpt_nested = iommufd_viommu_alloc_hwpt_nested(
>  			viommu, cmd->flags, &user_data);
> diff --git a/drivers/iommu/iommufd/viommu.c
> b/drivers/iommu/iommufd/viommu.c index 472381b96a8e..dab499d24c45
> 100644 --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -105,6 +105,7 @@ int iommufd_viommu_alloc_ioctl(struct
> iommufd_ucmd *ucmd)
>  	 * pluggable IOMMU instance (if exists) is responsible for
> refcounting
>  	 * on its own.
>  	 */
> +	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
>  	viommu->iommu_dev = iommu_dev;
>  
>  	rc = ops->viommu_init(viommu, idev->dev,
> @@ -218,10 +219,12 @@ int iommufd_vdevice_alloc_ioctl(struct
> iommufd_ucmd *ucmd) goto out_put_idev;
>  	}
>  
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> -		rc = -EINVAL;
> -		goto out_put_idev;
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> +			rc = -EINVAL;
> +			goto out_put_idev;
> +		}
>  	}
>  
>  	mutex_lock(&idev->igroup->lock);
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index 5f5c67b24134..192d46b8ccfd 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -98,9 +98,14 @@ void iommufd_access_detach(struct iommufd_access
> *access); 
>  void iommufd_ctx_get(struct iommufd_ctx *ictx);
>  
> +enum iommufd_viommu_backing {
> +	IOMMUFD_VIOMMU_BACKING_IOMMU,
> +};
> +
>  struct iommufd_viommu {
>  	struct iommufd_object obj;
>  	struct iommufd_ctx *ictx;
> +	enum iommufd_viommu_backing backing;
>  	struct iommu_device *iommu_dev;
>  	struct iommufd_hwpt_paging *hwpt;
>  	struct file *kvm_file;
Reviewed-by: Jacob Pan <jacob.pan@linux.microsoft.com>

FYI, for MSHV/hypervisor external attachment viommu usage, I am
considering a hypervisor-managed backing which does not require
viommu->iommu_dev.

