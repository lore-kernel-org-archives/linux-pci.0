Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994849;
	b=kAjsuN7b3R6tOV5xQ084d1D+OUsnzttkMrBN9e92h6FR5j8V4omfge8PxvqTxiHQxNii
	 2PDfXUGiyCcFO5XmxeoUAU4IxZe3vWreuoGTv3OPOAMX8S+0SZX/+XtNf7ZqhNXd9tAzj
	 L/aMRx6DdaiQW/BIr7aA4rwL1bpgFwOXetS3VKFxRyfc5MJdMspGlbeQXagxfERuz4Xzf
	 q0wTAxfsY9V5LWji9qW9VNYmaZghpxsmfbo+5JYZ3BITPq7+/sqSRAO5nrAExS8iWXNJJ
	 uB8osR8b1eBOpY4ZBMt9E+8IXTAYlh1L6WG5LCgUgtYwTplF+OU5iiMTbMgcrHNuR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dcAMMDrmFXP4w8qYh44UnV+K9o42nmGuJSETmSgHs/w=;
	b=3tHcSsTJSnl9SZOQSdrnlqCgcwZOAgsVro2ndTJTsAyxKoLwQVSSLd6lKEwtdP9FZ/g/
	 KHMnDSFIxb+Ub3IcuEFIejhUPdRENfUobtd1n6PrTF6LFUsdQG7YADSiKo6NSPaE/mXC+
	 lSmXgKZ2cIzbKdRF+P/Hqh6186VSF/P6gug1VJ1kO6QRtLhLrc3StWQEmnDURoB7iGDEE
	 9yGpzJ14ZqL02ruBnKZl1IXHeAJkXthjy+CXnKLI/O0Gq2Ahb/yopMRJIht/DLaOALj6e
	 iaSPPQ9GpKbu9ZIK0dllcgFn0zgMTwP5YuNhYUiuzskRhWMfLjMgE908R2npNLlKJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHtgjieu;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8599D606A31D;
	Fri, 11 Dec 2026 13:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8599D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHtgjieu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796994849; x=1828530849;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dcAMMDrmFXP4w8qYh44UnV+K9o42nmGuJSETmSgHs/w=;
  b=CHtgjieu8UFFxGcHjPEPzQwH0fwCjgp1MdK/bshLECZ3yFj+/F6VwA69
   fyza643oPxghroNDpPKBuizRO7LkJ7GfCqZfQjFXl8ivr6JTNPIKZSduV
   pfhFt1gsMCZJRFciShyXEDDjrR/HwuPqpoNUK/Kq0mvVoKa8oCd8d6f4v
   C7R+FdEaMuscpf6WoXyzWTOeMf5RMnGuEX4KJcCszYSmbn2ZE4V6DXPB2
   +JVga3NVMFO44tzKLVC46CualvPZnrwWYUvly/q6ZJbWR/fs7CapCRIv7
   vk1KbPxn5wGPkvK4jt+lJgcbopnkAxjjSfIPKbXreVBm6CE2tzhtOVvuO
   g==;
X-CSE-ConnectionGUID: lbLsq86FQsSP3IkLHrvEfg==
X-CSE-MsgGUID: gX/4DYOtTyy78aMsXE0APQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6030632"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6030632"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:13:57 -0800
X-CSE-ConnectionGUID: nfvkCNEjQ2y1JcxU9g8scA==
X-CSE-MsgGUID: llf5RWzwTLWdCR5Ly97M0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16270233"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 05:13:53 -0800
Date: Fri, 11 Dec 2026 21:01:41 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Yao, Jiewen" <jiewen.yao@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
 <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 02:33:33AM +0000, Tian, Kevin wrote:
> > From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
> > Sent: Thursday, December 10, 2026 1:46 AM
> > 
> > On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> > > Hi all,
> > >
> > > This is to discuss the use of MMIO-based protocols for generic guest-host
> > > communication, e.g., getting a TSM report, delivering TDISP requests...
> > >
> > > Note this is not formal proposals that have been agreed internally, just
> > > to start the conversation and gather feedback.
> > 
> > We briefly discussed this thread at PUCK. I suggested that we investigated
> > this
> > and I was surprised but didn't see an advantage. Sean said he was "resigned".
> > So
> > I think we can close this if we all agree on this thread.
> > 
> > But one lingering doubt I have is, should we expect the SNP exits to be like we
> > expect? If there is going to be some SNP userspace exit already we can share,
> > changing to MMIO may be worse. And given that it is mostly GPA based
> > already
> > there is not much left to tweak. But I wonder if we could get some idea from
> > the
> > SNP folks what they expect.
> > 
> > What do you all think?
> 
> [1] says SNP defines two exit reasons in current implementation:
> 
> "
> 1) TDI operation: the host executes on the guest behalf:
> - TDI bind/unbind to/from the SNP VM in the PSP;
> - TDI start/stop which translates to TDISP interface start/stop.
> 
> 2) TIO guest request for an encrypted communication channel between
> the SNP VM and the PSP, it follows the existing Extended Guest Request
> pattern to read device evidence:
> - get TDI status;
> - validate MMIO ranges (a variant of the PVALIDATE instruction for
>   MMIO RMPs);
> - configure sDTE (a secure IOMMU descriptor).
> "
> 
> I'm not sure why the two have to been separated. 1) has exact same match
> to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
> is general too.
> 
> Not sure whether any specific trick in 2) prevents it from sharing with TDX
> (plus some vendor extended ops)
> 
> [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/

Previously there are already SVM_VMGEXIT_GUEST_REQUEST &
SVM_VMGEXIT_EXT_GUEST_REQUEST, but most of the commands of these kinds
are directly passed to firmware driver, no generic GUEST_REQUEST KVM
exit ABI.

Only the tsm report request (SNP_MSG_REPORT_REQ) has a dedicated exit
ABI:

  /* KVM_EXIT_SNP_REQ_CERTS */
  struct kvm_exit_snp_req_certs {
	__u64 gpa;
	__u64 npages;
	__u64 ret;
  };

[2] shows SNP TIO is trying to add a new ABI to shuttle vmgexit to
userspace. Note this is not on recent public mail list yet, may not be
the finally intent.

TIO_OP_BIND/UNBIND/RUN/STOP implements the TDISP state transition,
TIO_REQ_XXX_/CERTS/MEAS/REPORT implements the evidence collection.
These are the common needs for Trusted I/O.

TDISP state transition ABIs have no shared data pages to exchange.
Evidence collection has data pages.

I think if we want a unified passthrough mechanism same as MMIO, we
should not have so many exit reasons/op_code/types/flags. We should
embed all these bifurcations in data pages.


struct kvm_user_vmgexit {
#define KVM_USER_VMGEXIT_TIO_REQ	4
#define KVM_USER_VMGEXIT_TIO_OP	5
	__u32 type; /* KVM_USER_VMGEXIT_* type */
	union {
		struct {
			__u32 guest_rid;	/* in */
			__u16 ret;		/* out */
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_STATE	BIT(0)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_CERTS	BIT(1)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_MEAS	BIT(2)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_REPORT	BIT(3)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_VALIDATE	BIT(4)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_CONFIG	BIT(5)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_SDTE_VALIDATE	BIT(6)
			__u8  flags;		/* in */
			__u8  tdi_status;	/* out */
			__u64 data_gpa;		/* in */
			__u64 data_npages;	/* in/out */
			__u64 req_spa;		/* in */
			__u64 rsp_spa;		/* in */
			__u64 gpa;		/* MMIO or vTOM */
			__s32 fw_err;		/* out */
		} tio_req;

#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_BIND	0
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_UNBIND	1
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_RUN	2
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_STOP	3
		struct {
			__u32 guest_rid;	/* in */
			__u8 op;		/* in: SEV_TIO_OP_ */
			__u8 reserved[3];
			__s32 fw_err;		/* out */
			__s32 reserved2;
			__u64 fw_tdi_id;	/* out */
		} tio_op;
	};
} __packed;

[2] https://github.com/AMDESE/linux-kvm/commit/07fb82367304fdfa438171aa18fc33bcc1d04d1b

