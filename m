Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703681;
	b=jmsj08sTK4h7jaG+YhkLf7s3WOaSqQ6jZlufkdFmu1pWDpnSuNKNPdD8NaAnzESnAih/
	 cKGQZ0/fkPcapDMCQ4/ilIp3EfQdkBG3kZ8dO58G8te5ppNpO0OKG12tl5afFahL7N3y6
	 VvUCAX7SxrX2Lcy6sF46yieq72rcL5/iYN8ee6qsBcy7mIWXnqUhE6ox+BMUDXJgYSyQW
	 u79diq6rXvAnReBaUyGSNeHQaB8lLIFmuMmzt3f2rd0PCa7L/pbARWCn0dADWhdpQd12A
	 AlMTSZtpqhCtdwGbNWXaZYHBOklfnCe1UTvDnfCEz50fXu4VotFR4ZPBKdv9/sT8aog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703681;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=g5qRz/IFkfcwdH68GwzhF0tKADyvZJ1bWAe136jUwC4=;
	b=XhDD3je0qmKbXeUfJhptScgsFFsWMzcv5gI07ECEgPiY5OjhSJFYVnZgnQbagf1+8QsH
	 wO0KkPbgZDwyUZwexlMP7/mxchOftExiKIrhzrNluQsjOEF27O1iI915gjvr/3O+FdY+5
	 ocUWqw2DR6zu2qyBcXX3W0w32bfspUulf0YHDrZswYMrga0wGzOwUXBOsN9QzE6pHKgKE
	 Gh3qmxMKMsGwgkiuXSSxO8REgKH3QqiO8JKgV8U2NpkNeP60Y6Puty4FPpCMtR7OaE7Ou
	 mcGvxPAxZxwtxeaRNvKN+sgiQDCCuPs4lDFLylCc+k57FYPSXxCfJvVkGmlkYBA9DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q7/ob67r";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9874E606A330;
	Tue,  8 Dec 2026 04:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9874E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q7/ob67r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796703681; x=1828239681;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=g5qRz/IFkfcwdH68GwzhF0tKADyvZJ1bWAe136jUwC4=;
  b=Q7/ob67rX2W2QLPDogyQGyUaKt//XaP4HbOJGwbP4PxXn4JliA8TUV4V
   L3AyF42RPLSDIHihIY48hmfo5O2dCdZISsaQxcEa3iD2oZYQO3gd1v0A0
   LhclOdnvOp9IM4+tTZ+KppHSDB7AmC1t794cy9uacESAIt2MRvw8GJ4L3
   3/fWCXw3q0Sw/pAHSj5xjROtRDEtuyjufjr0/JEysIAb0GFdaXoo1yWS0
   TQbq3nnq/IWg/m3S1XREHe6vgXag3XsfF0Dn14ePswGujlnuI00fydnGv
   Z4whEbiv+e3ulxUisJVHo1p4Yrl3NKQtZpgeyRbEmB+51P+txkGbFQdpx
   w==;
X-CSE-ConnectionGUID: QOUEvayXTj24f8vGSVrhcw==
X-CSE-MsgGUID: R6psYVlARE6dEJGwv75xXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5742549"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5742549"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 20:21:20 -0800
X-CSE-ConnectionGUID: 9FHR3QubQeSHpwxuj98vIA==
X-CSE-MsgGUID: T5NO+a7bSLuURAWrsIG9WA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14679057"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 07 Dec 2026 20:21:16 -0800
Date: Tue, 8 Dec 2026 12:09:33 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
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
	"aik@amd.com" <aik@amd.com>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <axeC/dosR0vBUjXR@yilunxu-OptiPlex-7050>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
 <CO1PR11MB4835925ACBDA84AE646D0F068C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CO1PR11MB4835925ACBDA84AE646D0F068C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 07:38:43AM +0000, Tian, Kevin wrote:
> > From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
> > Sent: Saturday, December 5, 2026 2:11 AM
> > 
> > On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> > 
> > I was initially pretty excited about this, for the reason of getting to skip
> > adding KVM support for each new type of data that needs to be shuffled to
> > userspace. But I've started to wonder if it actually makes sense once you
> > apply
> > it to the specific cases.
> > 
> > > Some ideas:
> > > ==========
> > > - Option 1:
> > >
> > >  - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
> > >    It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can
> > > issue
> > >    guest requests in parallel via its shared page.
> > >  - Concerns:
> > >    - The definition of the device is vague, the architectures decides which
> > >      requests go through it. No clear definition.
> > >    - To mimic the nature of vmcalls which executes on per vCPU basis. A
> > >      device should have per vCPU interfaces, seems weird.
> 
> is there an example that a vcpu-scoped request wouldn't want KVM to handle
> explicitly?

I think KVM_CAP_X86_USER_SPACE_MSR.

> reading this I feel Sean's concern is more on platform side which
> is not virtualized by KVM. 

Yeah. I feel the concern is not about whether KVM exits to userspace or
not. It is about the correct definition of a feature, whether it is a vCPU
feature (implemented via vmcalls) or a device feature (implemented via
mmio/pio).

KVM always handles vCPU features, even if it exits to userspace it still
need some filtering mechanism. So if we treat some device-specific features
as vCPU features, it would cause meaningless definitions and code churn in
KVM.
