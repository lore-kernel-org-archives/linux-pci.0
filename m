Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491309;
	b=l3XmgUG5PwGin7MXqM+C1WYN8OQ+ff4KJ4y2RIU/FYJk+QwhnyKsfQngvFE6/YzTtWbX
	 ykn01TbDBaHpKtYipiWSzVf136NhduUYiK1niwmCYZl7orZ8FPThq/IBAXpkJSmIFvvsl
	 zPdUxaeZDVsVhe0VAp2ua6REnD/sfcZPKGk0I/+UvkJnCd0m2z2BzlhgwVoo5ktqa4S99
	 9gcTByZo9907QyO2bRfHo/ZbKMAFn82O+64d19eyvCU/sg+7buANGWl7iJgsyLnFukQpq
	 a9ChrbKAj3Ef5Zs7cxZVBJwGGRN1DnVbpUCoNqOERQdsiJOXQksyqJU4BhcQFUejv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CYzt+R/azn2ou4hHVjmSVZotUBXXqcCy6c8oiZCrqpo=;
	b=Fh44sXULD0oq4xx1T7aZOQiSlTgNb2x7YNtDcbp69YVRZxQcpO5Lhl/T1rjthvHoIzLo
	 +Biv7JYR8Uy0Giq14OdgtBp6d072RxB+pTiVUQQ/hHgpX/dCpMKiCD/qaHBN519iHzrKR
	 LFbcIWEQQIxPJD6uQjXUTqLvMMnwUmoRkgiHDU4K+mqN3aAoDnQ1Dh9dwmt96ucv3Fop3
	 qiEJwZexMpaM3q8HvR1gYrWQexI5bEk2TQYQiWaRFdABLdNt0z5u4DbX3P6Z26XzEj2ZB
	 JTfzhaAph7T7/QKM3z2pf0PFTQLdFHlDBGHantLd2GS4wkrsXFFC6VRtXWRqmU5WGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grtbWCG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7A4606A683
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 20:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grtbWCG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871701F000DA;
	Mon, 28 Dec 2026 20:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491309;
	bh=CYzt+R/azn2ou4hHVjmSVZotUBXXqcCy6c8oiZCrqpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=grtbWCG1s9S2Dkk4eeqgWA0FtBbznk0HECQNl/2Nb2RBeZnwVlnJ+fqX4Xncw2t8l
	 OujYSfnXan0qVvbm00WW5B5HYeB2qbaQ4BQMiL6O6ee8GmtIPZ3R3yD00/0spNs1XR
	 Z2Oa4QRnI4Az56IUg+DnlytE6mRdvnUd/95P8OZB7QEHta5dF868G2BBotk4++dNUX
	 Exhjv+NtXZFTG1wN7FhIWSwcCrN1saPeMAGr4ogrRkApqhZRwna3RD2oPYIiK4v8Wi
	 ehKY+CR0xYQTHW4ftv36DbLDyzXw10QjNUt9eMQq9AkxEReUxm5VD4pL1DFtXfI9Ua
	 d+FWB8aWPG1+Q==
Message-ID: <sashiko-outbox-290861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below
 VMD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Szymon Durawa" <szymon.durawa@linux.intel.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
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
Date: Mon, 28 Dec 2026 20:55:09 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ACPI: PM: Honour StorageD3Enable of the DMA device f..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228231133.3379=
33-1-szymon.durawa@linux.intel.com
