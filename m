Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096514;
	b=pILmZuz6X20HdKWwkNdk5DsNt0y8fIbyCap/FUc6/pKiBBqCfV9Ys6hrtYkbAVsKXtw6
	 Bam3WrP0caoWTT+D7S1LWWU2Kdgv8qmHnJpkh7OMvGye07HsVaDarDmfjLE7bXfvM/KYI
	 7x4qRORyQQfKs5mhwqHxyayrAUCPFMORhvdEHxXTAcyBeLQ7IckjVHDUKlQVQRSyV099N
	 AuH/lbXFzG7BRpMYs3JWv1UJYbm35n5I4tGsedXRv7wJ+Ssz7vXcZLv/fbk16GDcDXfDB
	 I9/1niDteqbGp6kHm1KfuOMsYst9ZFU85vTE99o7op4Aqgq/6yDMoIvpzkTA/qaBIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6tcd4Lo5nZDRPejiCRUtkWL3OimsNC7XR5EZDRYkKr0=;
	b=te6OKQM/W0Bs7l0wLCBvDjDUZN9z714wwlDqVMsI59dLnqEZeV34WtB+6vekVJMSIYvx
	 tl+ILTG0YZiIYdwK/P+z1nd0UmDvPEdZBeCkRGw9+YEJcmTKjPGzqdq43wWaDtCZrTycm
	 gQMs/OzUROz+hl4EMAQa2+NePRWWkvgPkz64JQsiWdepENH4ONZjaVxTGIa9/SLEpWSy3
	 kug9yaDvJ8GJCDzluOkydTnlz5F3lxY5nYSClbq6lHVnmySTP4QqPC4F0bJiL2ET1uUhs
	 vDoGs2Gw1Blgaqkoe0lBdI4DiZxB10z+Ry/+yG9bKt76UwrHVicAtvNydfkLg4UO9dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmWgjaWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBBB606A32E
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 03:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmWgjaWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7404D1F00935;
	Tue,  1 Dec 2026 03:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096514;
	bh=6tcd4Lo5nZDRPejiCRUtkWL3OimsNC7XR5EZDRYkKr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmWgjaWi6JTDCxsw4/QVopJ3GTV93tdyl6/XZo3w/unt8NL1djAZDjm8yAIdqIpd6
	 KjkULOfVgDppYdKmk4j5+zomIQv3SZlQpDZqe+TygEJ23Oanr2oYaXb0V+3iQh0HD5
	 vUzz80nUHtWuOKMq0VfFkmO3Kwy3jy5HgjezVrWn+nJl6OLy5TJWCKneX7UHup6ZpG
	 qw2KT5NreiJw/ompwaypvEP+14/R8WVry9AFWR+W7r4pVC/+5LqOa2mhJIz3U3da4D
	 3EIojQVADECTxYfDd8jzIdWutwn34zlX+Tc665OlPSb2yUSPixKCRILX+e7DmLwNVT
	 v/7LGxutP+JiA==
Message-ID: <sashiko-outbox-242466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from
 runtime-isolated CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kris Pan" <kris.pan@intel.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130033709.2704805-1-kris.pan@intel.com>
References: <20261130033709.2704805-1-kris.pan@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:41:54 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1-4 and 9: no issues found.
- Patch 5 ("genirq: Reapply unmanaged IRQ affinity on isolation..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("genirq: Align affinity notifiers and IRQ threads wit..."): 6
  potential issues (6 Medium)
- Patch 7 ("genirq: Handle runtime isolation across hotplug and..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 8 ("x86/apic: Support runtime IRQ isolation"): 5 potential
  issues (5 Medium)
- Patch 10 ("net: Keep core-managed IRQ affinity automatic"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 5-8 and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130033709.2704=
805-1-kris.pan@intel.com
