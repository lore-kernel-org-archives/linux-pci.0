Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019283;
	b=W5shv1s+uZd3xRt9gyMReCSUtIn0aYnbtlUA/7kF7N8oUyyoFCS3WdZHzezX5Fepww9d
	 bQPcQLpm3u93JEcvtqsTcxB8/rUlsQlwLbeqreHu8ukcJ+Hpp0PcK2qoG3P/jBwXSyQ95
	 I8cs2pij70xQKxRCRhKvkwx62dpQEi8HoBwBi++4l+srtDcR1aKdbFD+zDsY6MhiQzYh1
	 HTb21NVH5LHt1Fws9USeP2GKJwqXau3KEGDqfSHyX/rgAIJrBqrgbAyy2XT4iWHJQnQ/d
	 ICiAMM2sRpgvTp6omjrSJDIAggOg27TFAlILMpJcob6pDENy+nxUsFcnKyiz5di4OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pRP2H9anK6C9FCN/DwHNEPKRkGcryht27rhbi99pKnk=;
	b=pszn0grM2rkFzsu7SjIl+YIJfQYhYw5bR1pOqRrtenofunS6cT3vbEv05/ByX5o7vz16
	 ZhzM2puoyiWZrl5qzjG9amCjKdNzi6X3GhJQVkwTtf+ut7cqPqJyKNcqmQWp/8G0osTsm
	 jTAwQbXyMLJ5eEFvA1GWgUR0iHVzFTXyKJzWMEMn4VreYV9+LKNJVfKJvDWYfEajJt17q
	 gIVbZRZxMUZ92yjgV7WiK7gdNa0KEtUbvxQNYAliivTTaJgzXa5264HfQNrQHx4fSX1v2
	 DI15JW7FdAD4ktA1cMyygYM8WSgkvatb/3IGDXdnQSlZIiQKPh2Jf2qncRaXKE/+hbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+45IzBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2833B606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 20:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+45IzBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A841F01562;
	Fri, 11 Dec 2026 20:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019282;
	bh=pRP2H9anK6C9FCN/DwHNEPKRkGcryht27rhbi99pKnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+45IzBwFdKQkPrKoaFvkrsoX1DImEwyqQ8ZzmnG8D9nhpLCb6+77w9fxdoRLZkVc
	 QF7m27BiaxRS+S9zaAIzcCxXFAkwd7SZjZT72LzNbFR2KVU2b0b6MbPiKV5mq4dWPp
	 FIrBURXkszKjtejNvhP5Enwk4DCI6S8PzLkut2idmBmE7dW3ebQhaY7bD00kVWSCni
	 E4bKksOrlyovtn9h6j/8annjkWmnX0DNjXDYIXekxNTWf1JO83T3G+XyXbYISVvn86
	 R8lQEKT/HrMuW8QFvQ2VhXOdNaqaWJLqn4FfqyBgM9kb2Y0sQU1IsPBbR/WPBgcBog
	 0I5biumr7hdtw==
Message-ID: <sashiko-outbox-264488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] PCI: meson: Add system suspend/resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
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
Date: Fri, 11 Dec 2026 20:01:22 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: meson: Add system suspend/resume support"): 7 potential
  issues (3 High, 2 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-pci-mes=
on-suspend-v2-0-cd4fa0495430@iav.lv
