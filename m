Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697579;
	b=JPyOvyEEmYOvhJtfMwqmLAilDi93vS2LooMRRc7VMbJAffPaf57Xy/qGOG5eKEG2xwr6
	 1f8cEAjse0EAY7tldVFkZhbpN+qzGDOZWClwujfR9bBzzaKleEnfcyBbI3Qk+WFusX8Y3
	 1BoeWCeD/4iIDD9LcoCn3GdPxovwVrTd+EbVltossdxrrXm3Uwc9ny/FAE9atv1WEZjXq
	 gLXvoxk3DtHqwytNbmz7rDRxLE6mNo8Qn61sYr9d6Yk9aou5eJY0n5tfXxL/D7AgT7kOT
	 MGvsbfiFXxYgfXGafpk8PMatFadn02F+fR2ATpZAVxOBsDxOtxaJHC7X4YWTgVi67Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
	b=bDRe/fzsL3UXOON/VKPUeHe/vgYxsfBVcsBGAVGqNKMUSW/1YdDnlSRWWo2NjbDPOiUC
	 QNDwZmBhoHlXezuIN6UyUgcLMagP1pYMIbJUIoribmm0ZsFPaPiCYlECmraBv7cWj/jup
	 PxIOzqtXUnHd64dE12OKtdxtkw2ZtuEd2iNVDVV+IW8di+Q/HsJeOVPLxP3BVpwMGVkUp
	 VTNkiSQZV9imZ1m2ZhefyNX/IrvYeP7CuNs9In40rfYhb9GMZtwoMrNJ6Gz8YBHmyCS/c
	 E2I8L+RGN4UhEK3iRbb2p8YWwwabGo9giwQihWgPPEDnLwelA1Fl8QFFdVS8sPn4adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B911C606A33B
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B911C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f01f296937so29572335ad.3
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697578; x=1797302378; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=EgQRU1dyXmgD0z4398LTRoO0i0HJT14gsrNqfZGDZTpuRZ41bCGbGnJbByNb+KfkvB
         F8zOKllQvsUNxRRYz86ye8R3ePHbY7GoaoL+Dgo/QnRQgnc8oCrM7S0utG24p3dvFnAz
         zb3Vi4nSRhYtU1ic0r9chgPRCYSLC+iK9n/FOsuUonfqwT6rVjB2/26ndMX3V9DyxJwA
         XSjdBR37pW3mTNt0YDmA7evElGV2SuVDHMSNeufKsuoKjU/+7KBz/3Ndve1w+vPw1g6e
         bU8q1R9VlvcX7h3nNZK2AcQxncu88M25ep8/UiN8ZSlMGjyKyoQxAu1TnEkZ498Oj7KW
         TOiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697578; x=1797302378;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=uvYgYpBb3NHZdR4iu7ESpPa3CiHm2oIPwy6cpPtINc0hsxZxVCvlxWwEsB5J9apraL
         /DVvwZug1jpXotVJ+yNPtlPj5calxyyZyD1/oLdnQRZsp3Y6JjT221cIo+0it2s/2LMD
         sMnjHKfbm2BqhqsU2/1vfQJIm3L6r8/npXiu2kAJ7OBqgJrod2rFBQrywrOR7/tNWqtG
         n/CBFPDe8iuYtbaUhmOuqD3th/HYc4lZQEirIAq36KYTd9MVs7KLUMgP7wBOs19IQLIf
         DD4WDSfxTKHmjTaA4ArjSZg/PZY3qxBhC2IN9XfZCY6VutSYah9CIozTwnLKgldZCbmc
         Rh3g==
X-Forwarded-Encrypted: i=1; AL+hErFXRjUcoXRqMpXBtKqh2bZmQzehpDKfz2//xQ0ETWhiMVWkqJs02wGwZ6JclPNI8cybcm3KlINHF+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8giDC9rMtRJVP0Ju7usXOB0JT0A5HRWvWt2nroopFjHWELF04
	L9tlvuy3VGsNovm7sdHQ5NACa40Tl+vscwQtDVp8lIroiHPTi4Bj2H6S
X-Gm-Gg: AZFdTZeAOdFHjOxzT3QhuDya6Swdm03ZEarkMQ1xpGw6ROXjatXgru4255CEufEMTHx
	RKWbW0E6vhgH8PY6LfjA3Ik6uRCpmYwvfK8D+dt81ch0adFkxmx6rNmAVGY7q7CcwyNMAJQdhmh
	nc4sUxjI3XBb5UzU9z8ji6MI4Z397esnTouY8kjb1NevJYxFdA4vLU2olgXiWBPpyhwMErhRb8O
	vqC7qeEpfzSh+aO+q8k4nQ3eJY8YTJcDwN9hI+lvpjvpMDP2cF7y37JjR0zi5sa4ky8lXrG81B+
	UKxj3lE/vM6Uy+ut1Q2ZqlEJr5JiTr9b7Eft4i+Iaa43LnrJABd/+rVvis3LNQKYvs0AGFtzYQY
	iFMJLzReWqRxmQ7ASMQv+UM/vdFVE0nQCw8nt1PeY5yY6VhRz2qemFrnNp8IjFexTJADW9RHoiY
	llSpBPh5sNCasfXKRx07uGlPiGXSH8zJ9WQofjBCEESidQvFvDGoRg0JCjtmaYgEP9j1HXP0Z7w
	GpUohduzSHRC+rQ0APaUHc81aNRKCl9wk1/QmA1Au9jr9rftuteFsqoLVEzytnbei1GFo2kHqCb
	d7DnwbhA8V3dIODQRzxviQBQjEnD9zjaLNzirG8E8pISW+JaYUU3bqvUjeetteSKzQNPmpK0NxB
	PPMl3OZb8Zj99WXpT4egQmj0aXBI2hSTkCNQ=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr11252156a91.39.1796697577991;
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1772838a91.3.2026.12.07.18.39.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 02:39:36 +0000
Message-Id: <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
In-Reply-To: <2026120844-marlin-abroad-828f@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-5-alexei.starovoitov@gmail.com> <2026120844-marlin-abroad-828f@gregkh>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 04:01 PM Greg KH <gregkh@linuxfoundation.org> wrote:
>> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
>> of devices, and binds through driver_override.
>
> Ugh, really?  We are trying to get rid of driver_override and want to
> taint when that happens.  Please use a real pci device table, that way
> you get all the proper functionality of autoloading and the like.

I cut autoloading out of v1 to minimize the diff.
I didn't realize driver_override is frowned upon.
Will drop and use real pci table.

Say, vmlinux ships with two drivers: mlx5_core and bpf-mlx5.
The question is which driver takes the card.
xe and i915 had the same problem, so I'm thinking to do what xe did:

  bpf_nic.force_probe=0000:01:00.0       this PCI function
  bpf_nic.force_probe=pci:15b3:a2dc      all devices with this ID
  bpf_nic.force_probe=*                  all devices in the table

It can be a comma separated list with kconfig default.
bpf_nic_probe() will be built into vmlinux and gets to probe the device first:
- if bpf_nic.force_probe -> load bpf_prog
- else -> ENODEV, mlx5_core takes the device

By default the list is empty and mlx5_core takes all devices.

> Otherwise you are attempting to do all of that in userspace and that's
> only going to cause problems in the long term (i.e. look at the mess
> that dpdk and virtio does with overrides...)

I don't quite get the dpdk concern. People used it forever and
will keep using it. The only way linux can compete is to be better:
more flexible, faster, etc.

I doubt bpf-nic will eat dpdk's lunch. There will be user space networking
anyway, but it will make it a lot less appealing.
The key advantage of dpdk is NIC in userpsace, so it doesn't crash the kernel.
That's what bpf_nic is aiming at: safe(r) NIC drivers.
They will be built into vmlinux as light skeleton,
so users get them out of the box and enable with bpf_nic.force_probe.

But the bugs will be found and we need to fix them in minutes without
affecting user space (1 second to replace the bpf_nic is imo amazing
result). This bpf_nic_mlx5 user space binary will do BPF_LINK_UPDATE
to replace bpf progs and won't touch PCI.

dpdk folks might be able to do such 'live NIC upgrade' too one day,
but they don't have it today and that's where good-ol-linux takes the edge.

