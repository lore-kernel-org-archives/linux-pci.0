Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706474;
	b=U7RvT3japn13c76TTgUNmXMaTDe5nZSB07oRRSeks2vz+5L2637mZv4lXdkPTbIQSzrg
	 krA+h43IYx4pgb5uVhGD1MwDFvOjN7qB2V+JEci0kPqIsdiExeg4nZkuaEVauOsH6Eog5
	 sxTsYi2ZnCedC5F1k2PYEI7i7SpO/VMOvL8ZCqkTt+23Gy4T+8OajxbHa46wOhrtcSh8Q
	 cSlXjGn2AmFUiAq4Xx8mFZq+sxh99J1f9wf+WPXpXEvc+8j9TgGFsHQMPt4GvrWCD8K3D
	 n3+FufaGmVW9fFS+13SLsZc+ccj2Y3mrjkvLEQuF2NEU2AsGqTbe+SNGQSbLRFzTUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r9I9U8O9jtJlAilOHmtrVral/QnGoBxuPbP12roPULc=;
	b=Z0dKLEyJPBvnBdm3FkQ6BAPzAU4nNtYwBcrF41CCllVJrMhvH6X6OXpgVUnJAWL0rZiL
	 7hH3W7Tv+urq6hhceUyZAyjpDOf30m6ZKp+l8DL3XDjrj5Yn3r07r9TV8ZsaoP10+02Nm
	 nzYhVYFK20vxmQedF+2RcCqm6J+amAWDGtSXfj5dP0Bos2OGYLVr8Maew06AGSGBD0r79
	 lgSYhvEYbbrRHSls9DpYBIrC3eS170eFfzDvNe+ywbySgfZPeC1Sof7RWFIyWL3epY3Sn
	 ginrZianRNxGOg1Ax4PR4ZUfTF3mKjiAMLt4x5CtT/A8FgIKKWbsEvFDCZ5ibmzAIJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cC0LzbrU;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BAE606A32D;
	Tue,  8 Dec 2026 05:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cC0LzbrU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796706474; x=1828242474;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=r9I9U8O9jtJlAilOHmtrVral/QnGoBxuPbP12roPULc=;
  b=cC0LzbrUUVcmiNhus60QYiU/4f6oJ7qToc5PUNw5UH9Oi2w8u86MkUlf
   Q4XHD/UN1uzstSTH2WrqDYMiX1zepKXaK6DMWXOQ7yB3SsXHuUzamm8nt
   kKKMIs9GehJhIn+IRxYuwtI0BELCO0MPXalFPiy4CdC6UUPc/HSmMicMo
   hpH4+PpmW7iNzyQAbSMNKaH3SfinRj7hdZxMmKCiH07iTuqkNsZZ1DKqn
   AN6RD0JjOWs/7pYTJPlC81+rz1acaCM3qlPRxB8hwWOBzWAbWxeoygBpc
   Jj5q4to22mdBF9o9vpZpVHtqGL/d52uvo4jg5VEtpkVgrMlU86f0hma9q
   Q==;
X-CSE-ConnectionGUID: GxmAA6TJT3KbIjKbhpTHyQ==
X-CSE-MsgGUID: mkO9jf9MQ86yusXFxQd8Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5562240"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5562240"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:07:53 -0800
X-CSE-ConnectionGUID: rI2zR4ePQlG+WL0qbHAekA==
X-CSE-MsgGUID: eg5pc26ITBa5VGmaVgYKSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15186863"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:07:49 -0800
Message-ID: <da1c8988-052f-4ab1-91cd-6e466114dec5@intel.com>
Date: Tue, 8 Dec 2026 13:07:46 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: Xu Yilun <yilun.xu@linux.intel.com>, "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "Yao, Jiewen" <jiewen.yao@intel.com>,
 "Reshetova, Elena" <elena.reshetova@intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
 "Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "Fang, Peter" <peter.fang@intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao"
 <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "aik@amd.com" <aik@amd.com>,
 "x86@kernel.org" <x86@kernel.org>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
 <CO1PR11MB4835925ACBDA84AE646D0F068C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axeC/dosR0vBUjXR@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axeC/dosR0vBUjXR@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/8/2026 12:09 PM, Xu Yilun wrote:
>>>> Some ideas:
>>>> ==========
>>>> - Option 1:
>>>>
>>>>  - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
>>>>    It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can
>>>> issue
>>>>    guest requests in parallel via its shared page.
>>>>  - Concerns:
>>>>    - The definition of the device is vague, the architectures decides which
>>>>      requests go through it. No clear definition.
>>>>    - To mimic the nature of vmcalls which executes on per vCPU basis. A
>>>>      device should have per vCPU interfaces, seems weird.
>> is there an example that a vcpu-scoped request wouldn't want KVM to handle
>> explicitly?
> I think KVM_CAP_X86_USER_SPACE_MSR.

I think you want to say KVM_X86_SET_MSR_FILTER, with which the userspace can
filter the guest access to MSRs to cause the exit to userspace for handling
instead of being handled in KVM.

But I don't think it's a good example. This userspace exit is explicitly
opted-in by userspace, so it's conditional and special.

I think what Kevin wanted is an example of a vcpu-scoped request that is
essentially not cared by KVM at all.
