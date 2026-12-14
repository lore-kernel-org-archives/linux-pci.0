Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274390;
	b=JzXNxng82gkQd8LZvWWM8dvsMsmlKwdbV9OzLt1Ht/izYHRyy4pKqwDWCGeKjWy0wdQ7
	 qBohtpnMMDRJAdBQe5QBejSVOGBCS5DWwtAFTXhagUzcA5HvzX7KO0b5badt9zQDqiDZX
	 LeZ0oahLLMI288aO0zIC8KvXeLwCv5QqgekkldO3sri/KLTGXjXt3fb2Ovi7OVdYVkDBV
	 12HwHuD/MYgxNcj6db2fSmVLTFXqN2ak4Va8FXhfIa9vWqGLuJL1C8X4Gp05BoMDXG7QJ
	 ohyppO4b3EiQFp2pq1ay9KVLqsjR/wYQj2r9MWVs1bAI6TMdRpI51OEJH22zEOJap0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r5tVLmifc1otdHlKClwImR8TxQVGZl5FErSQfVi1Zhc=;
	b=0wuXXHHHMbni/Q9IUf+3cpNaMbpD/kqZFVqBjnLLdv4FRv2Xgz4cc/pSPlMJWPTpTnua
	 ecXHnGF9B/x4HsRev1/puT6lMvM+EpUF9MI0ElTfGu+ZvyozOL3FeYSmFVOidlXFKIaCV
	 AvrHHO0+CCu3EMsFF7FO7iGy/ro4hUrrk8bKnk8Yr211HojLLBvz/zUz2FjHcjK3fCt1Z
	 jbZbXnKc53YtU/rM3IbLwwfQ4/tV5x3ett2+fGLYxJua2/W8VMpSYeaFEqNUA3FW13T0Q
	 W7cvSFtSFsg95pJTxiIQ13pe2qYk2Fn4gJnMYagatc7XwE1GqAHRbH1OmU0Dteoi3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ov4vwjIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE05606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ov4vwjIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDB661F01565;
	Mon, 14 Dec 2026 18:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274390;
	bh=r5tVLmifc1otdHlKClwImR8TxQVGZl5FErSQfVi1Zhc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ov4vwjItGzFxL5HjC+2yFAudpz+D4oCKpAouCu7lNzNVLObXn3uedpuoYXH7jys6F
	 sx1kQQzpUTitDgFWyaW6qZR2I0IuUHPXJyLSS0Smham5AZy2oq/LDBrismT7on6p0z
	 yFI8C+kmjp/W2BG9e/WKm+fTMNmso3LbHYE+O8BXFHLzQZd2TDGta+sdFLh+aXLDf+
	 pfjP8tS1kzqdr58mAZpQ7zf2apYwgoPAMYMLrYWXeFQKxu6xIVEZ1GucxSsUhdcQMc
	 OEv049369hWjeocqxiMNkQkT0+SQSvi1BP3m+DDd9A8P7l8ABC+R5KjFJOp82OVstX
	 Ela+2KJgZQxBw==
Message-ID: <sashiko-outbox-269307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in
 $(OUTPUT)
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 18:53:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: missing Fixes trailer for out-of-tree
  build fix
--

commit ac0f84fd0d741ba1db12ffed0eb3c7097425ee20
Author: David Matlack <dmatlack@google.com>

> selftests/liveupdate: Build objects in $(OUTPUT)
>
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
>
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O=3D or OUTPUT=3D. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
>
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes an out-of-tree build bug where make compiles test objects and
.d files into the source tree even with O=3D or OUTPUT=3D, leaving stale
artifacts behind on make clean.  Should this include:

  Fixes: 80bab43f6f23 ("selftests/liveupdate: add userspace API selftests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D3
