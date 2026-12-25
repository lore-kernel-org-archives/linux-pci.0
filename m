Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181301;
	b=np8MZoFW8L0bGpBFWfJuJVaMmJrfVT1KC7QWAKKTb7+CyoKmCsEtzKg2d0MoFS/PRO3K
	 nxGcawfMSARZXTIDWVb6AQClcjiFKl27IGxNll4g1wlv9RlywNuxg1atOF0Htfhj0FYYb
	 6PhN5ud6F1rmjSn6AYa3bWGFBGWCa+taMm9xa9shf0OFNiFO55lbJNUYdzOdc6pZlz8qI
	 gzM+QxH6V0xWQbPsUkqwTKnsyngKKhp9SUAYiW4v/Np+IcI1mgj/JhmI6BjmfMPFMo0lk
	 vCXBvrN3rs7u4h4PTd0g9csBekB6/OKUxIfjOHnRxSMReRZ3t+0ETAIkmNfebXl8+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181301;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yKMfk6h99hEc6tBYDZHuZuLIUrkoQXH47WHrR9WLX6g=;
	b=Gfo1rVaJ9m8fM2+/ytan77N8SRBalk/gf4Tnnm0w9NJG2G9bhz2MjX3kukiWJmurpYSs
	 2pfZgJgL25vw3PSSbc9ps58qgMUpC3P55YjOidFsGtE69hifZx1znFiSJwtL2K4FG/3jD
	 rmuT9kmZ9XUrUhZEQiStuaj+wvD7W9pRk1wQjtsf8rcCkf5B7CRzIbCTjIpiCuY5TtbXL
	 cxmZ8Jp+LquCPrEB42aDzIqNnphpO+7+7oE2N/E+nFpgP1p1+mkzq2VFWQx9Zdp1i025I
	 zBPC2U/xPBikHxBg8UModHdZ9lbv9Gr8hyqwXQMsaUO76heWa+XstJBO2ru77dcZ9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zruc6LDz;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13D2606A31A;
	Fri, 25 Dec 2026 06:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zruc6LDz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798181300; x=1829717300;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yKMfk6h99hEc6tBYDZHuZuLIUrkoQXH47WHrR9WLX6g=;
  b=Zruc6LDzU2oyyBUd89y28BQ5W04e/gau62jbRr6zFUg6YTUQXE8CyYwG
   mrh8EAjDmTMTB/N2MzQZDkHEpdcKIABYRMw7HPg/umDTrr46us3HCNExd
   o1w5DQzmlDYLfvKU6bwOWb7Y7POZbJVF7X1wEoaFlenvC9IJRl3wd787w
   IKTbUGoq7+jc8h8LeFRMd0854Wn6Vv3/NbUXQ3fuaxRylzI/OeM/o6bDH
   FIaJhjX+SSwfNjQiOXEmPkQSRVWztFNfIBErXE1t0Anc1Sg/bD3z3lpgq
   eotY8mC6kh48JwbrFwtYhvqQ2i413b2xUUeH2m0EN+n5vzGL8eFzA7mHa
   Q==;
X-CSE-ConnectionGUID: w7Y7UTxrTHmghqMYSNOFsA==
X-CSE-MsgGUID: ZwFArP/qTXqaU7nmu+vwZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7273191"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7273191"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:48:20 -0800
X-CSE-ConnectionGUID: c1V1OhL/TZSLkSFXGNB7TA==
X-CSE-MsgGUID: lsKZ4Bu1Tva9IikrZI7bJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="20022735"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 24 Dec 2026 22:48:15 -0800
Date: Fri, 25 Dec 2026 14:34:08 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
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
Message-ID: <ay4OYLjMjvpxiO8B@yilunxu-OptiPlex-7050>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
 <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
 <85ec21de-0f06-4170-806e-cfd8c556b0ef@amd.com>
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
In-Reply-To: <85ec21de-0f06-4170-806e-cfd8c556b0ef@amd.com>

On Thu, Dec 24, 2026 at 01:41:27PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 00:01, Xu Yilun wrote:
> > On Fri, Dec 11, 2026 at 02:33:33AM +0000, Tian, Kevin wrote:
> > > > From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
> > > > Sent: Thursday, December 10, 2026 1:46 AM
> > > > 
> > > > On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> > > > > Hi all,
> > > > > 
> > > > > This is to discuss the use of MMIO-based protocols for generic guest-host
> > > > > communication, e.g., getting a TSM report, delivering TDISP requests...
> > > > > 
> > > > > Note this is not formal proposals that have been agreed internally, just
> > > > > to start the conversation and gather feedback.
> > > > 
> > > > We briefly discussed this thread at PUCK. I suggested that we investigated
> > > > this
> > > > and I was surprised but didn't see an advantage. Sean said he was "resigned".
> > > > So
> > > > I think we can close this if we all agree on this thread.
> > > > 
> > > > But one lingering doubt I have is, should we expect the SNP exits to be like we
> > > > expect? If there is going to be some SNP userspace exit already we can share,
> > > > changing to MMIO may be worse. And given that it is mostly GPA based
> > > > already
> > > > there is not much left to tweak. But I wonder if we could get some idea from
> > > > the
> > > > SNP folks what they expect.
> > > > 
> > > > What do you all think?
> > > 
> > > [1] says SNP defines two exit reasons in current implementation:
> > > 
> > > "
> > > 1) TDI operation: the host executes on the guest behalf:
> > > - TDI bind/unbind to/from the SNP VM in the PSP;
> > > - TDI start/stop which translates to TDISP interface start/stop.
> > > 
> > > 2) TIO guest request for an encrypted communication channel between
> > > the SNP VM and the PSP, it follows the existing Extended Guest Request
> > > pattern to read device evidence:
> > > - get TDI status;
> > > - validate MMIO ranges (a variant of the PVALIDATE instruction for
> > >    MMIO RMPs);
> > > - configure sDTE (a secure IOMMU descriptor).
> > > "
> > > 
> > > I'm not sure why the two have to been separated. 1) has exact same match
> > > to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
> > > is general too.
> > > 
> > > Not sure whether any specific trick in 2) prevents it from sharing with TDX
> > > (plus some vendor extended ops)
> > > 
> > > [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
> > 
> > Previously there are already SVM_VMGEXIT_GUEST_REQUEST &
> > SVM_VMGEXIT_EXT_GUEST_REQUEST, but most of the commands of these kinds
> > are directly passed to firmware driver, no generic GUEST_REQUEST KVM
> > exit ABI.
> 
> I am pretty sure SVM_VMGEXIT_EXT_GUEST_REQUEST will end up exiting to QEMU too to handle the certificates/etc.

Yes, it sorts out the certificate request and made a *dedicated* KVM
exit ABI, it is listed right below.

I mean we now don't have something like a generic GUEST_REQUEST KVM exit
ABI, which could serve similar as the emulated MMIO approach - pass
through requests.

> 
> > Only the tsm report request (SNP_MSG_REPORT_REQ) has a dedicated exit
> > ABI:
> > 
> >    /* KVM_EXIT_SNP_REQ_CERTS */
> >    struct kvm_exit_snp_req_certs {
> > 	__u64 gpa;
> > 	__u64 npages;
> > 	__u64 ret;
> >    };
> > 
> > [2] shows SNP TIO is trying to add a new ABI to shuttle vmgexit to
> > userspace. Note this is not on recent public mail list yet, may not be
> > the finally intent.
> 
> but it is.
> 
> > TIO_OP_BIND/UNBIND/RUN/STOP implements the TDISP state transition,
> 
> These are handled by the HV (which will go to the PSP to execute them).
> 
> > TIO_REQ_XXX_/CERTS/MEAS/REPORT implements the evidence collection.
> > These are the common needs for Trusted I/O.
> 
> These are supposed to go straight to the PSP. The evidence things are attached on the return path to mimic the existing behavior of SVM_VMGEXIT_EXT_GUEST_REQUEST. I could move the evidence to the TIO_OP_BIND but TDI_INFO (the one with all the digests) is a TIO Guest Request and I want to keep the digests and the evidence together.
> 
> 
> > TDISP state transition ABIs have no shared data pages to exchange.
> > Evidence collection has data pages.
> 
> Right. What you see now is the result of evolution :) At the beginning there was no tio_op and bind/unbind/start/stop were implicitly attached to the guest requests which did not work well.

Sorry, I can't remember why embed tio_ops in data pages is not a good
idea.

> 
> > I think if we want a unified passthrough mechanism same as MMIO, we
> > should not have so many exit reasons/op_code/types/flags. We should
> > embed all these bifurcations in data pages.
> 
> Data pages are for the evidence only, I may just add another exit code just for that.
> 
> How many exits do you want here? Happy to move towards generalization. Thanks,

Not a internal decision, I'm just thinking Trusted I/O is exactly the
kind of requests that KVM wants to pass-through, so only one
exit_reasion (such as KVM_EXIT_TRUSTED_IO), an device ID and a payload
are good enough. No need to specify sub op_codes, they are all
meaningless to KVM.

> 
> > 
> > 
> > struct kvm_user_vmgexit {
> > #define KVM_USER_VMGEXIT_TIO_REQ	4
> > #define KVM_USER_VMGEXIT_TIO_OP	5
> > 	__u32 type; /* KVM_USER_VMGEXIT_* type */
> > 	union {
> > 		struct {
> > 			__u32 guest_rid;	/* in */
> > 			__u16 ret;		/* out */
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_STATE	BIT(0)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_CERTS	BIT(1)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_MEAS	BIT(2)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_REPORT	BIT(3)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_VALIDATE	BIT(4)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_CONFIG	BIT(5)
> > #define KVM_USER_VMGEXIT_TIO_REQ_FLAG_SDTE_VALIDATE	BIT(6)
> > 			__u8  flags;		/* in */
> > 			__u8  tdi_status;	/* out */
> > 			__u64 data_gpa;		/* in */
> > 			__u64 data_npages;	/* in/out */
> > 			__u64 req_spa;		/* in */
> > 			__u64 rsp_spa;		/* in */
> > 			__u64 gpa;		/* MMIO or vTOM */
> > 			__s32 fw_err;		/* out */
> > 		} tio_req;
> > 
> > #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_BIND	0
> > #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_UNBIND	1
> > #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_RUN	2
> > #define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_STOP	3
> > 		struct {
> > 			__u32 guest_rid;	/* in */
> > 			__u8 op;		/* in: SEV_TIO_OP_ */
> > 			__u8 reserved[3];
> > 			__s32 fw_err;		/* out */
> > 			__s32 reserved2;
> > 			__u64 fw_tdi_id;	/* out */
> > 		} tio_op;
> > 	};
> > } __packed;
> > 
> > [2] https://github.com/AMDESE/linux-kvm/commit/07fb82367304fdfa438171aa18fc33bcc1d04d1b
> > 
> 
> -- 
> Alexey
> 
