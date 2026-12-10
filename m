Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881392;
	b=H8jMb+WzTzSBR1k9yTh0xShLiyHq7UX7f2BNRwGb8y6uMZAJWG8h0aAimO8Ebme+zeM7
	 L63nvp958Bxb4phIU3gFIRPHzT0Bsa/JpI38xrfbzlHbK1fEE80+xE+sJrRvI0j+X205i
	 3ZJ8dkCy7v4jtXXr6U219osEaLOUPIhLmoItD6SRSoe2e7QiINWIxh8Zh2POdDTENXVtX
	 z0wC+4+etzj7fbXmsH/XSvPbrXE2vamZUvGddIJIfv4r+GHTNJIxuSyj11c3tD+ZGAEy2
	 Badook+1b6ys27e+0n07Etws2RMbWIcybrQUG4pyWKByfoKKcnw8LxGNcVh4nzNeKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
	b=AA8bdGUBxVXHzQeQEzBb4+wjQ8db58StopGUBZzlNikD3EzYQ+wU/BtOCPtqUCTvx3ac
	 jT/j5j37nK90shMglJk/GEWYF4IIbi0RNDtzLWN/CvHvBzlps2/qLCmNGS06yEnVqTTAF
	 Z4JJR5hyepFFmCdLSKUBtwhHbOEEYSRyShlP3kp5/s19Dp7roeimKP6uVUp5K7hR1aKCd
	 Z0aivDnTJ2guBlDwEGetQF8Jv3GmSh6uxBe9rt0LEohdSZ3BRvq5PoR1Y5Ja2pPgkZkW5
	 upxG4T4rAihGL5kuNjhnP11UhtIUYyKSv0PxwHbNo6ZxVUT9V7pkSoEhxzwHju6nggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWjhg5TY;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B21A606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 05:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B21A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWjhg5TY
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so826602a91.0
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881391; x=1797486191; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=lWjhg5TY+m4g4sHyRfWhVhdz+ZFiHLl1z/g1/mLxN/571T2zTIdoNqOXnsPtk+xw3O
         xgnRANzr6ASKanKO5SJGKfjAMYoL8cK5VS3/II6HGvPYmNGRQxjwn6qyq2g5hhVW6YRg
         Lm8zgUf/iu0MTWqPBCT6ZSaJEuDvDuwKd1v9S2vaMGOMjMGFLDTHkyPi4lDcMRYOgThm
         2hFvcrrCQLlKX6izVJz9iTwgP03olMPEGyBleNl3a77itkRRFxZifKjudgaHpWfjBNi/
         TDrXpanl/8354Wc/sqLBWxLtcGKFqQ4jtqxe1t5Oy1luiQ30+zCda1M/Q6LIUV7Oap0W
         Ahpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881391; x=1797486191;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=FZs+pWSAA8MkRkp3yqDlxp7+XytWiCYTRJQNYueI64CbxJ5E2YF5jxK7lO5EoudVDV
         PyJfQZ6XWmBeTfM52ntQsfhXF8MCRZvdmRleJakgfFhI+hzpSuVUMoiUUVjSrUdh2mzF
         EgNeyF+WBS/tK3vVKjvCiu9Hs5O9CBhn43gnk3cD6oB720R+RcBlMWaWyzMgSlvaduXT
         gMXevw8960iZ7EirbzsSbN2vlqoSVw2Uaodx7UIj1E01QJ5K+LhfW9ZbyCmdr5TcYlgr
         ReuojIOoE5ojEryRweo1GNaLwOOyaxP81LupaasRG1yRp1sOHoOkbDj2KypjOQaugjMG
         bvGA==
X-Forwarded-Encrypted: i=1; AL+hErElvdPS8/ac7HSpdqQeCmBI5ZUE2gGAdSUjdq6x4qXIy6y6GolkgE/zW19EC5RZ54j9eRBHGmFOiRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHVwlyzgNaftV1JvlUxuvJthqzTHl8kkTm6F/NnY+AL6HQvtxf
	2xQtJV9Vyi7CwHqYsgaABJW9sMnaaR7NRdR6eIVhfbX4PopNWrpzUFFw
X-Gm-Gg: AZFdTZe4ZNZzKdE5ytAD3cFBidrztpcP6IEHRgTDAqQB6+xGsBxff/XcLx8a4bixI4T
	lrwiMi3fmvM1KTEFAl4n2laRpzLW3iE2lCTUFDo5AN0lnImuB9AFTNy1LswiHHFSZRblHfZCIeQ
	ExBdAHJnSu9JEDqT6bqbuJ820jizPvZP6joIgo/Ua50wkmEi6S6FJNrbXegpgUi6A6hNQ1LhEET
	6YmpaJHlJ64jtzkbUbtHwkCkpeR+Sc4a0bqE7ColNfiSWhcGTnmpgd5WlA1il9bKe6LGmc0runI
	yuv4A8BnueRx5muBwu5npqHNsivuSGvHC83HlNzCZ+7DxoVkX12BDl9TpnVu/x4fzYcwnOwOKnZ
	uVeXw1Z55ZZO17afU6gg0xH3Apz6EKxXPt3XCJuQX84axVn8ExURp6Lq4i7aD5VMdD+Vf+MRQww
	sUWwazYiWO9BeDLlultf6vD5eZIjkDx2YP0cbSshkLAVpk4tJuHDAzRr4s7+WWfuV2r36a05zHa
	dkfmg2/OkdpJ2uas8fkZr1iwzOf/Z/F+jNx2SRZtnxFC9/h1er5/M91xlc64bUAV2T2QevcJms9
	ajfzmS0kAAgio2fSTqvLAuAXctmOOiDQQV2845dscFNqub65OPFUb/qfUd3yq2XQcnfaaLfdyUK
	RbN0Hrj3TlZrS2T2JsWHSr5toBc7IBKKzOA==
X-Received: by 2002:a17:90b:6cf:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b86f6b8832mr5143142a91.10.1796881390847;
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2184912a91.4.2026.12.09.21.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 05:43:09 +0000
Message-Id: <DNGTAIO6VZ3N.3MU0SLW28R066@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stanislav Fomichev" <sdf.kernel@gmail.com>
In-Reply-To: <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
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

On Wed, Dec 09, 2026 at 05:18 PM Stanislav Fomichev <sdf.kernel@gmail.com> wrote:
> Do we have any examples of serious security issues in the drivers
> themselves? AFAICT most of the recent issues were up the stack?

few recent examples:
9a24799e219b unprivileged user crashes mlx5.
62b68b774f06 UAF in fbnic
64dcbde7f8f8 crash in bnxt
c0aceaf65b70 another crash in bnxt

There are bugs, RCE, LPE all over the place. Got to start somewhere.

> Any plans on taking a look at the other subsystems that deal with untrusted
> inputs, like file systems? (basically wondering why start with the nics)

I have no experience with file systems, but I imagine similar approach can work there.
fuse did it, so, I guess, bpf can hook in similar places?

bpf was born in networking. Then we did XDP in mlx4, then mlx5,
so I can judge the design of networking pieces and steer bots
into reasonable struct-ops api that imo fits overall networking stack.

> This might be a good excuse to work on netdevs in rust? Then even bpf_nic
> parts can be positioned as hardened vs "unsafe c".
> We'd need somebody on netdev side to review (I can volunteer) and the
> buyout from the maintainers ofc.

well. there is rust-for-linux and there is rust-bpf.
They are quite different.
In rust-bpf we do panic=unwind and using bpf arenas.
rust-for-linux promises memory safety.
rust-bpf adds on top software fault isolation (via arenas), no deadlock,
no hang, no crash guarantees.
I say bpf_nic in C and bpf_nic in rust-bpf are equally safe.

While rust-for-linux isn't really an answer to safety and security
that I'm after.

I still need to push few patches into rustc and into llvm.
Then I was planning to do bpf_nic mlx5 in rust-bpf and compare performance.

> Why do we want the drivers in the tree? If we can give the environment
> that's hard/impossible to screw up, maybe that's a good excuse for us
> to not spend time reviewing driver changes? The distros can package the
> drivers for a seamless user experience.

I think bpf_nic drivers need to be in the tree.
If vendors will not volunteer to maintain their bpf_nic drivers,
I can maintain them. Not a difficult thing to do with bots.

Also consider hid-bpf. All bpf progs go into drivers/hid/bpf/progs/ first,
but there is udev-hid-bpf and people do ship out-of-tree fixes.

All production sched_ext schedulers are out-of-tree and I don't want to
repeat that. See bpf-oom thread when I insist on having builtin bpf-oom prog.

> Btw, Kuba is on pto for a couple more weeks in case you're looking for
> his input (I see him explicitly on CC).

Good to know. I do want his input.

> Would be nice to also get a sense on where this is going long term:
> - What are the plans for full feature parity?

I'm not going after feature parity. I was planning to add bpf_nics
with features that I need. If vendors/whoever wants to add features to
them, then great. Let's collaborate in the tree like we always did.
But there are limits. Take mlx5. It's a jumbo driver that supports
all generation of connect-x. Some of that HW is long dead,
but the code is there in plain mlx5_core driver.
Do we want that in bpf_nix-mlx5 ? No.
The drivers need to support only modern hw and aggressively
drop old things from the code.

> - Is bpf_nic the new meta in driver development?

Too early to say. igb is a simplest thing to run selftests.
mlx5 is fully functional and tested. I have couple others. 

> - Should we encourage new driver submissions to go that way?

Way too soon.

> - Are we gonna rewrite the existing ones on top of bpf_nic?

No. Take mlx5 again. It covers all hw including rdma.
I see bpf-mlx5 powering the card where security is critical
and mlx5_core handling a different card potentially on the same server.
Or mlx5_core powering the hypervisor and bpf-mlx5 VFs in VM.

That's my thoughts so far. We're learning by doing.
