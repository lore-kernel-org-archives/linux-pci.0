Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370198;
	b=imDozn37Xi7VXjQhvWkbvZpQd+/bpldzvlIs4WbXEP2zCGzpzyQhvYUjXvOrcjRs+gC1
	 sXOZdWGjGXfNdcejpHb7uOnucwaVyyWt9wdxtvRfvjCl5WYH7gEsahLOqYLU+PAbYGeYq
	 4DkhOYrZZlGoMTEBZ7xrzWDQp2ovhSl261ui0vccXSj2m/3MoAgtheM4d6V1V2RxeuDVq
	 gujiVpiqb/6EgYiheIjnvntbviYx6uPjBukIxI5L8xibgtOGj8AScbZl8ba24SuTaJm/E
	 9LPTeUN0cRWvdatkW4+bcZuZ2GnoDcFpwLGwHLu/ZKJU/bIFhxPu7MLsnVdLzeF+ffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370198;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=WXGs/j3pvh083/gyx6lvX9n03WR51rilr/upBlnGqNA=;
	b=2TetXQBLFMVlzRmjob5DiGJgY4dykf/bdvlYl36VlVRlZfHEKqb0B6DJQb/8YyYxaU3B
	 H8kxT57W8shcvWo+2GBcEnxpQWOdjRTt2nZ60iBpDwyD5lnGrp/xsrniF0ylrDSwT5/pZ
	 SlR+se2EuswIJ1NPBzF7PgPamlpFZ687oBehOtfUrssYu1jCcbE/kr3x7A8uCD68yATpS
	 onCt7vYnWKEQqdS6yjN4CXd+7Y6gnpiMpvxGX63We+asRrucUYUqyGjQRsVn5ejM5ytHP
	 efLuLc5hs9Oxwgw0GWitSoyOqNT5O9qLCIrwjXOXW77TSDyD7XpU2xIO0M1loJEm7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SnChS1Z7;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCC5606A6A8;
	Fri,  4 Dec 2026 07:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCC5606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SnChS1Z7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796370198; x=1827906198;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=WXGs/j3pvh083/gyx6lvX9n03WR51rilr/upBlnGqNA=;
  b=SnChS1Z7DTv+LFlTaxdC8u2QAydPYuTWu43yu7hOHYWs+k/cO8lbDNrl
   RZwQGZGS4ID5w9DC0A5enVxSYxjWBMaoD8iKnNF1tAxqkqKmXpcWTI9Z/
   xpYNFbUx5zdDM6hEYeZQyANS82UgeZZHSBiJpHacr8K6GvIraMVIfYtlF
   An+K7XJfFfT/DaZsYpfHBfp3ofmn7cx4h+IV0D4V73xRH8mErSZ9j1DN2
   7pxDQhfhgdB4J4SUa9ufN01Dbm6uaADYRXK55H5RKw2aGGcb8m0VIiPsM
   kAM6eLbEFgCX2m5g+MaNjmIVyN5lLa8glI5NaxIsDLTpthk9nxVWzdUCT
   w==;
X-CSE-ConnectionGUID: jdvhgRDLQZGRa1OSRy0F2g==
X-CSE-MsgGUID: M0tsM9ptRP2FX1QRRMY9vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5393135"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5393135"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 23:43:17 -0800
X-CSE-ConnectionGUID: 2D4d6XPYRQi1u7ou31CqgQ==
X-CSE-MsgGUID: BmYyB845QSe4exE7mlljcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14217562"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 23:43:14 -0800
Date: Fri, 4 Dec 2026 15:32:02 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: kvm@vger.kernel.org, linux-coco@lists.linux.dev
Cc: yilun.xu@linux.intel.com, yilun.xu@intel.com, seanjc@google.com,
	pbonzini@redhat.com, jgg@nvidia.com, kevin.tian@intel.com,
	rick.p.edgecombe@intel.com, linux-pci@vger.kernel.org,
	kas@kernel.org, aneesh.kumar@kernel.org, aik@amd.com,
	x86@kernel.org, zhenzhong.duan@intel.com, peter.fang@intel.com,
	chao.gao@intel.com, xiaoyao.li@intel.com, jiewen.yao@intel.com,
	elena.reshetova@intel.com
Subject: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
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

Hi all,

This is to discuss the use of MMIO-based protocols for generic guest-host
communication, e.g., getting a TSM report, delivering TDISP requests...

Note this is not formal proposals that have been agreed internally, just
to start the conversation and gather feedback.


Background & Problem
====================
In CoCo world, many vCPU operations are handled by VMM via firmware-based
vmcalls(GHCI/GHCB). The scope also extends to system operations like page
attribute conversion & system event reporting. KVM handles these requests.

Later, people tend to use this vmcall mechanism as a generic communication
channel: guest exchanges some requests with userspace VMM/firmware on the
channel. KVM doesn't actually handle these requests.

So KVM needs to interpret each vendor's vmcall opcode to find out which
request needs to be parsed by KVM, which passes through to userspace/firmware.
KVM also would like to define every request exiting to userspace via KVM uAPI
instead of punting all vendor defined register states to userspace [1]. It is a
maintenance burden that KVM doesn't act on these pass-through requests but
needs continuous changes to relay them according to vendor SPEC.

TSM report(Quote) are the existing ones that use vmcalls to exchange
attestation blobs with the firmware, see SVM_VMGEXIT_(EXT)_GUEST_REQUEST for
AMD and TDVMCALL_GET_QUOTE for Intel. Trusted I/O are the upcoming ones,
SVM_VMGEXIT_SEV_TIO_OP for AMD [2] and TDVMCALL_TDCM for Intel [3].

[1]: https://lore.kernel.org/kvm/Zg18ul8Q4PGQMWam@google.com/
[2]: https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/
[3]: https://lore.kernel.org/all/20260924041032.1096569-3-zhenzhong.duan@intel.com/

BTW, more background for Trusted I/O requests: A guest exchanges TDISP-related
requests/responses with the host to move an untrusted assigned device(TDI) into
a trusted state. These requests include: TDI state transition (LOCK -> RUN ->
UNLOCK); getting TDI attestation blobs; even some platform-specific requests,
e.g., AMD has some requests to let the firmware verify that the MMIO/DMA mapping
are set up as required and finally enable Trusted DMA. These Trusted I/O requests
don't require KVM action, but need host driver (vendor TSM driver) mediation.
For example, TDISP messages go through PCIe DOE mailbox, but the firmware can't
control the device directly, the TSM driver relays the message.


New Direction
=============
Actually KVM doesn't need to be involved.

In last KVM forum, Sean mentions if we could use emulated MMIO to exit to
userspace VMM and carry these request blobs ([1] also mentioned this approach).
It seems we would need to define some virtual device. The guest writes the
request into a shared buffer and triggers the VMM handler by an MMIO access.

Some research has been done before, mainly leveraging the virtio-vsock. The
main concern was that virtio is too complex, and some VMMs, guests and guest
boot phases can't support it. So we are looking for a lightweight MMIO-based
protocol.

Some ideas:
==========
- Option 1:

 - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
   It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can issue
   guest requests in parallel via its shared page.
 - Concerns:
   - The definition of the device is vague, the architectures decides which
     requests go through it. No clear definition.
   - To mimic the nature of vmcalls which executes on per vCPU basis. A
     device should have per vCPU interfaces, seems weird.

- Option 2:

 - Narrow the scope to Trusted-I/O. A virtual PCIe capability (a DVSEC) for
   TDISP capable devices which forwards the TDISP state transition/attestation
   request to the userspace VMM/firmware, so the scope of carried requests are
   naturally affined to the device
 - One PCI config register receives a shared communication page (GPA).
 - Another config register for the doorbell.
  -  Concerns:
      - No support to other features like TSM report. Keep on using vmcall or
     make a dedicated MMIO device for it?


Thanks for your time.
