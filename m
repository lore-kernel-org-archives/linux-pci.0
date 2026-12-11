Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010255;
	b=1h4JApelK4wtLuDKtyoEDO4KeHk8HRMiCIKwhX4iuqKYD20skYYBpTm5CGV0Gyxo2vXs
	 NY7LvsZXmuelPXFX+eRQ1YCv6ioJxvD1lyE7XERnJG/yrSOMvRKWfkotZJtdAX/hdw692
	 9lSuJr8JLtz2t3sYLOjSiSx8pS6irhqmZJlPWLbbnqeulU3JjA5yzoY0/lbeb68DZpdsP
	 2E6aldhk4uZGS7vGTnnZ8b+NRfBsrQwbzpmnOg1xJDDuNbf8SKFPRmABPyiPEjjkceA0J
	 hURGasH8pDmZ0KCc70N8P05hQb8S93Azzku+FTPOCsTU87l1pfXyT/0ZXNzACPh9Jdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1bH1/StjPANNZumCouFCSCPoTiHg1GYgltTzynfrUg=;
	b=JYQmtnsLDTZt7MpmaItx+Be5Shi65YFB2H80Py/1OudX4W4cJ+Pek1Rxm0lDxxNvSNtg
	 bU4KgRS9R2cF3yVMvy9lVdhiYEMbbBo9UvfslDHipSzxizE+C6VqRTmtL5bsDJvJoqkEW
	 iGBJvRFWfINa5opiE18KyXa3vr1lvcuR56LuMG5anJIApseFzwlx6nXY2iUWmR+prNp4Z
	 ywVxyGj3ex/gLmQCn02/zFAi76B3Y1LNTIelJop2bQZATvQDpNt++ROfE4OxIzMXJlIZ5
	 p8HZpTL75ft2YU4En+S9vu5E+6uROHG1jIqTuE0sqroS996KlM43l9+ARyv6ES6sH5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0ipF+UF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB0B606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0ipF+UF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4581F01564;
	Fri, 11 Dec 2026 17:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010255;
	bh=F1bH1/StjPANNZumCouFCSCPoTiHg1GYgltTzynfrUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y0ipF+UFHTpgydV+JO0cNSG202h5xb0JwxQYvj4tp+ugkQlyeA8wSVZc6pLj97uDQ
	 gCmPBhoqkhBvmLUlkryXQ5dlHD9XSitpE0d4RoymW5evYyBf27Bson6op7HjltkMOf
	 JF0POQAxiKJoJ+tJRxRisbGjk4RfbJtnmqYkGfxHlny7eQKo+FILu1+P7vN9lYEBAR
	 lSYv4mJ/kxAN0fY3PbGXf8cYm7mJ50ovXn5yzLcnGkZxIsBeCQIYHTwvArSf3etR2N
	 e6YzjW9KymErPmKi6njmtBBylxCCCNe6Uu+REulUKMVS9ap6oR7yB7GZar1/9UmqA1
	 7p734kqKBd0Zg==
Message-ID: <sashiko-outbox-264135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and bounds
 issues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 17:30:54 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 2, 4-9, 11, and 12: no issues found.
- Patch 3 ("PCI: endpoint: pci-epf-ntb: Order cmd_handler start..."): 1
  potential issue (1 Low)
- Patch 10 ("PCI: apple: Remove MSI parent IRQ domain on probe fa..."):
  2 potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162734.3259=
6-1-lee@kernel.org
