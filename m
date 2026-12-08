Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701519;
	b=QN8u9HyvX4RZkGMislmj8143v/m+aUa4tEPbHEC6C3ZLycp8m4u0Ulj8frJg66ZYsh3X
	 uNVW5CSGss7WUR96xKKulzIEMiPgSFbDhyjZVXBImAQbGgFZhWzfvrjmDHYx8XnaVXhPh
	 x6+vSyIBDE40ctQDtOFPPMUUrUoMnIEian6YM5GbMIbY2+anUQzpnlN6rIPHcCNVI2m8g
	 lJ9H81VY/n+4UNuYI0NTCKGZxURtdGLVwKduizDsffSC1nfn7xaEqJ8bHF/JpBOoUD4Cp
	 EcWW+kiDtgrk52W89Rg9o+liJPpfhSwoEP2Q0uWqYak2tNECPqery224tW/OMb694kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RYXymzmaY0Ym6qd9H0qpiOVAbaH7CO2uclNoTxVpXsY=;
	b=0tz5LDNibIMuVbrs+w/DJj/Ld52hsZA9Arwl4fqUO7i3jPzdLp6XSsEjz2m0sAFtuj4E
	 uF+jj0cn6qcES4v4za9Yi34xTbfBjcScxiF942ToFrSpNLSILoBe3LtKMUC3AKDbJiTQM
	 CMUza9NVJyCKIhWFCK98NxQ54zFD3HGEh31OT71qRzsAFZ5ojHKFlz6mXXa/xc4zS9zOi
	 q76ClCBfi61o1OXDchcF6Df3UDfIXDTiYuubbAV5l10Rfwznj8rSf2jobbSoUKCtqllcW
	 L2mWKVqEjNoo2lotepHcj9htFUQd6XbfYLEpKvHqSd/pr5TEve8rria9d/NGaLpZgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3eeTGrm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF32606A339
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3eeTGrm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B941F00A06;
	Tue,  8 Dec 2026 03:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701519;
	bh=RYXymzmaY0Ym6qd9H0qpiOVAbaH7CO2uclNoTxVpXsY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=H3eeTGrmanC0ASD29w/2D6AHFb8sNpPwB0AuQuigObON3/vJa762HHYBBsqT6KIl5
	 ZtI6VF6UvBJbHYGSAuWtUvFRmtQY8y9ZtAIWBt3sJ+qhKoPD+Tqci+E9DaMfc2+M6U
	 JlimWcVlap0+xC5+t2Dt4dDoOsgNaeBArSuf4ISZnRjQ64DcyvjbqsAQqyV7cNP85E
	 XcLPskYQ43LhSAr1O2wN8xVn/llpZBmJNeAqCSWuI8hDtqpOB41WTsxsmPdXQLivJS
	 j6TG2ahdJSUw5dVqQ5rXwmNdAqHxk4dTsTiE4o7TgPyqUI/HyvxOnoQA4AoEGY+yaa
	 CdMoZ9EB3Y4Ug==
Message-ID: <sashiko-outbox-255704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/34] Introduce NVIDIA vGPU manager
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, linux-pci@vger.kernel.org
In-Reply-To: <cover.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 03:45:19 +0000

Sashiko has finished reviewing this 34-patch series:

- Patches 2-5, 12, 13, 15-17, and 23: no issues found.
- Patch 1 ("gpu: nova-core: populate VF information in GSP_INIT"): 1
  potential issue (1 Low)
- Patch 6 ("gpu: nova-core: vgpu: initialize runtime parameters..."): 1
  potential issue (1 High)
- Patch 7 ("gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap"): 1
  potential issue (1 Low)
- Patch 8 ("gpu: nova-core: mm: replace BarUserAccess accessors..."): 1
  potential issue (1 Low)
- Patch 9 ("gpu: nova-core: mm: retain BAR1 reservations after u..."): 2
  potential issues (2 Low)
- Patch 10 ("gpu: nova-core: mm: borrow BarUser for temporary BAR..."):
  1 potential issue (1 Medium)
- Patch 11 ("gpu: nova-core: mm: add VramBlock"): 2 potential issues (1
  Medium, 1 Low)
- Patch 14 ("gpu: nova-core: mm: add SharedGpuMm"): 2 potential issues
  (2 Medium)
- Patch 18 ("gpu: nova-core: vgpu: add r000 plugin bindings"): 2
  potential issues (2 Low)
- Patch 19 ("gpu: nova-core: gsp: factor out NVKV payload conversion"):
  1 potential issue (1 Low)
- Patch 20 ("gpu: nova-core: vgpu: add VRAM slot pool"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 21 ("gpu: nova-core: vgpu: query VF assignments and prope..."):
  1 potential issue (1 Low)
- Patch 22 ("gpu: nova-core: vgpu: add instance create/destroy"): 2
  potential issues (1 Medium, 1 Low)
- Patch 24 ("gpu: nova-core: vgpu: add GSP plugin communication b..."):
  3 potential issues (3 Medium)
- Patch 25 ("gpu: nova-core: vgpu: add instance boot"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 26 ("gpu: nova-core: vgpu: add instance shutdown"): 2 potential
  issues (2 Medium)
- Patch 27 ("gpu: nova-core: vgpu: add GSP plugin RPC transactions"): 2
  potential issues (1 High, 1 Low)
- Patch 28 ("gpu: nova-core: vgpu: negotiate the GSP plugin RPC v..."):
  2 potential issues (1 High, 1 Medium)
- Patch 29 ("gpu: nova-core: vgpu: send GSP plugin configuration..."): 1
  potential issue (1 High)
- Patch 30 ("gpu: nova-core: vgpu: update the GSP plugin BME state"): 1
  potential issue (1 Medium)
- Patch 31 ("gpu: nova-core: vgpu: add CeUtils commands"): 1 potential
  issue (1 Medium)
- Patch 32 ("gpu: nova-core: vgpu: scrub guest VRAM with CeUtils"): 2
  potential issues (1 High, 1 Low)
- Patch 33 ("gpu: nova-core: vgpu: introduce SR-IOV PF APIs"): 3
  potential issues (2 High, 1 Medium)
- Patch 34 ("gpu: nova-core: mm: keep BAR1 self-test page tables..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 6-11,
14, 18-22, and 24-34.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com
