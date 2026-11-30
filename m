Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006986;
	b=ENiqMopJLAd2u1b2uLhmR/pVTfDOBljRZk7/4wYcU3lfTIDr29ei6usqJvGDyHAOgj/k
	 tGrZOp2E9yrkbNckV6jRGzfLs0N4RgGs7dMrOc+aPtl1L7ClL/wgoCl0/7XE14gZVx+/N
	 iD0zNLbH663u4NVuqCCr5dVoJYs/03CBuDcDCtgfPvVFJ62yVYvxgqBjVbhLaU1yh/aNx
	 hdU+lYr+dUe2/2WSu+3kDCOWKh9oYyfINgTHVLfRpb0gnmIB9ZBGEe6MNaGDYTP26WHw/
	 32yGos1qX05wxTIqVDw2qCkBtG/Zd1M283bmxT2W5G+bJU9iNl7qypHSwolZPioilAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XnngYehMGIeJsI5iTBqcfdTBu2DIXWr5LGkGhufoVv4=;
	b=xRlsbuJrVCvD9qeMofUBSokCjr4ygknwMN7j+xM7SE/FBSKZvqxKZclpPVE5KFo+fZmQ
	 0CS4A3eUcT/y/5+316F3jNDAkuKxKMbaGAmTvcaAP1ys3GJmUHw9bB2XRu3j1TQuTRXla
	 OEl1MbSF33uioOIR3pxRPqm72+wgDMsEWKE1WaK71LnU+s+OKkMIKwYz8pTRsU5BTV0jj
	 wCdW/wdaBWPjpTSemy9wplZPBLtb+NYFATo1ZtcV8cBcqBix4pcHH/OoDBWI1m7GKhtIu
	 9/N9bgUGFB49hZDZm7COdy1Cl4oZievPp84o9gE9aRnkrNNZTZOXWtlf6UXE+xb5hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFimlM5z;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99809606A325;
	Mon, 30 Nov 2026 02:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99809606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFimlM5z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796006986; x=1827542986;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aSpXU3lybEnS3Avc0kizjMar+Ev6TqYZM7qXhNN6bMA=;
  b=KFimlM5z4RlCvHPy3kSKlC+B7B7hVk66EZTbhZHjxJajSfyJPSAu9lcb
   SntP4OBP13rDxuYggF7/YzP9936PYaAqyASKGJjKAg9IcIC77xSgQ+gBD
   Aung2//jnRQAEP1sQpDuyo5gAz/D4MIdvxg503C4wSM4934kNGIYoZpy+
   7vS6C0ah2j3Kwfih05BObaBEA/KgTALd7Ndz8a43V0C1+vlrdlmCxrKpN
   UIifMsgV0wImZEyjh1AUot036ty0+c2etRTkYEIk8f3dcC6lT7A1nXQYo
   ydlF4oxrBycUztYipQnAsjTtd/lzsfqMxh9W48jX8WbJrQIPV7Y4u6vtQ
   w==;
X-CSE-ConnectionGUID: SHWq8sYzRb+kaXJpaKqmgA==
X-CSE-MsgGUID: vKddO9TxTwmnX/qRrfthNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4731084"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4731084"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:49:45 -0800
X-CSE-ConnectionGUID: d0codUC5SPqpBKgx2EcAQg==
X-CSE-MsgGUID: z33Gwwu5RQ2/k6sqp19l6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12691421"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 18:49:38 -0800
Date: Mon, 30 Nov 2026 10:39:03 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev, Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 02/18] virt: coco: tsm: Require PCI operations when
 registering a TSM
Message-ID: <awzhx5VvnK/HZyuv@yilunxu-OptiPlex-7050>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-3-aneesh.kumar@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125081121.379481-3-aneesh.kumar@kernel.org>

On Wed, Nov 25, 2026 at 01:41:05PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Reject a NULL pci_ops argument in tsm_register(). Every registered TSM
> now has PCI operations, so registration no longer needs separate paths
> for TSMs without them.
> 
> Registration guarantees pci_ops is set, so call pci_tsm_unregister()
> without testing that pointer again.
> 
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: linux-coco@lists.linux.dev
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

Reviewed-by: Xu Yilun <yilun.xu@intel.com>
