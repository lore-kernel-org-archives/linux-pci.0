Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609430;
	b=hGTbmB8xpzc7aqyYTF0viAHW0SJ+KgN+WMHRhxEc5x2MXMzugms8rtqh7InERyM9l13i
	 Ho43V/Ad7P4lBkJIH+C6N8yrvAc+cJYQO+nGoEcD3QfRa2d0CsvkHnNqGpvnxS4uL1Pke
	 upy+OufWQaxEgmSz9VoDFCBea+eidWQq/FVWSkTDlUyUTsWhth5ZxysupnHXgtcG1PuC6
	 zhwVgGodF/zzzR5bMPigjbPne0tiYqCsZ4Q0NlEL/sDEcUV2Bbg54QZFQBTfNGk9vcPAP
	 n1rmDU67xgTZF+JPFa+o+Cp4iV6K4WN2tQfk5zfsoGyk6SlSDtmz/v+yh653B6+iV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eUQJaVElcUseI3mcDa/6oqqJrwhdLfnx3JJ+7LKAPLk=;
	b=OFVZSYhVQxvM801LgsIh+hq9XRcEJwalsK14GS8kmpZYJbSI5nNDfg50Si5CCUhRrYfs
	 N4qmU0XfgDXAeenpyQLxXm9cOjxwJxush8HkA+VaIThW7cv1MuGxuKZskUae2ApsrpAE1
	 eZog7jqsF3PcQ8rdfgNq1386ORWYkZPJCi2eWE5ANjeOktbgGV3ri5vg94vJnjvLYUyHM
	 9A4GxsKS8Mvy9W8K7sLs0wQYMm3Btos8n1nAa9KbEKwwttlM5LvImPJUJTdT4sffb/Z2U
	 gxYH6oIfMeqqJvaMXvWF3EPOAttNrfAst414MSkszQaqfLkLTEtatj8cM5ZZLLZSg7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aamQEoPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD4E606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aamQEoPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2186E1F000DB;
	Fri, 18 Dec 2026 15:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609430;
	bh=eUQJaVElcUseI3mcDa/6oqqJrwhdLfnx3JJ+7LKAPLk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aamQEoPid/1CXY0ZLAZju655/iiPWiDDKtVWCjoTnSWGjaFsFjS0mIn1NJquh8s4Q
	 828xIJY1wXBPZvy1v2u2itM9bkpI5rSq8kGTs9gjnM0PySaMWM4ucLK1sm6h67s7o3
	 4sX+Jx0tEUEgI6KxhpYjnDqHYzON+Rhqk1ujumLgEm8RFkUfsMTbTuJc97gFoV+u+I
	 cXP6T+UMrNYn8F/ifDoe1khDaKHKMNOjBTWEJp8ZumdxusWoCHOTyUd4RQHPstCAkQ
	 P8Ha5vikDHxYbNwTTHKP9xltXxTFlL/PNGI9iZnFS5Pf9vwDCtolk5UkjVmSL0G8aE
	 EH64oSu4krBCw==
Message-ID: <sashiko-outbox-278114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: of_property: Remove dead IORESOURCE_MEM_64 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218154842.29811-1-18255117159@163.com>
References: <20261218154842.29811-1-18255117159@163.com>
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
Date: Fri, 18 Dec 2026 15:57:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: commit message inverts truth value of removed condition
--

commit e400a24db987e5d449c1d6fbd203885082314044
Author: Hans Zhang <18255117159@163.com>

PCI: of_property: Remove dead IORESOURCE_MEM_64 check

This commit removes the IORESOURCE_MEM_64 check from
of_pci_is_range_resource().

> resource_type() returns res->flags & IORESOURCE_TYPE_BITS (0x1f00),
> which cannot contain IORESOURCE_MEM_64 (0x00100000).  The second
> condition is therefore always false, making it dead code.

[Severity: Low]
Should this say the second condition is always true rather than always
false?

Because the removed check in of_pci_is_range_resource() is negated
(!(resource_type(res) & IORESOURCE_MEM_64)), it evaluates to !0 (always
true).  If it were always false in the && expression, the if body would
never run and removing it would change behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218154842.2981=
1-1-18255117159@163.com?part=3D1
