Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546771;
	b=lYmOASherGw1C0nBr1XviJVLU0cBJZFaczfnTOD5nylX5KiF9QIbcvamx3V1i5e4azap
	 WUd/4NwU5mMC8yeeT1HZOI1+49SmgTYLUx7Xb1Ao4mOwBNKxm5Vt9T7GkFtbb+iTFs/wW
	 kQ72I5rn06QSfGopjEiN4UambyKe6VD+hB2cAgh3G3rUldAnFWzx4AcWyQ5NtRne+9wNN
	 grmiGcT2PuaUzQ+zH8dfVNNQSkrnO4P1jgxH0ytMy79zOyhAgFf0pTkQA2/2TmiDANa/e
	 dsy1WE73aBxmJQMAq4H73XnN/9nBGSEEJLJWXS4MBN+RxH48XxOl6uBeeb3sZjdfDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546771;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AaCHZglVemWY9N9EU+1yh4SutvOz98zlD1RzZyW/Dvk=;
	b=KB6VCBekWv3gJ/9bEzCwrkioJFZTcvH0m63N9LKD49t7c40aSZLklh9BS9XhZLylsJD3
	 c8kby45jCtLSdd8SaETZru4Kg/I/IwZHpZPTqphjlYnnL1adUhGlWIpDrcECVWG0lWjTg
	 rvJoq4B0NRUiRFK4IQbHCTHlclnzRe8sLbjVKyKJ7QY9Fs70JXKhEio/xveQFkHXbaRYu
	 wyjxEReMvRUBk7rZw0yT7cuwb4Sc/ozhBtKC7iwTAyVUUzDVYNXb9D38Ddo4eND26WCQZ
	 F6Cff4COSAlimH78Ms2oMk3aenC07CT9w3+YvIjmF/5GL/cYLGXd1DFfMlb55xOGWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KB0/w7oC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4636F606A31F;
	Tue, 29 Dec 2026 12:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB0/w7oC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE7A1F000D9;
	Tue, 29 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546771;
	bh=AaCHZglVemWY9N9EU+1yh4SutvOz98zlD1RzZyW/Dvk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KB0/w7oCTFnNLO1aSmbpvLRV0573z9B1g/FUjm9lT+gVCq3bQ4+hwwTp0I+jn+Mjc
	 jxW3edNG+eov8hVB5HZQ3etvveA3fv6GlWcu4QyWNPbuNlyKFpEhECSwE3GoOKeh+S
	 cKPZaSZ42nP24VvgzYCpiQTWgX7i0s/gecq/Vlsqf8vsS8pxEDtpvzVNLg5egLez7D
	 l5EZ2vMrBKAvN+9zT5laQ9CAf6xlX+PA95ym4NLALh3N6SarBbloPl3p/vf7FBa1yK
	 PuOdqKvCbvtU6m3TP964tUFm+EP4a9hL/vL1g+d5sMujIBVwdtUPTR/E8CB0zXtM+p
	 FJ2KVV+tea1og==
Date: Tue, 29 Dec 2026 17:49:22 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Sherry Sun <sherry.sun@nxp.com>
Cc: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	"rathodpriyank@google.com" <rathodpriyank@google.com>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Frank Li <frank.li@nxp.com>, Hongxing Zhu <hongxing.zhu@nxp.com>
Subject: Re: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Message-ID: <azOk4KE1M1Gxskwm@debian>
References: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
 <azNX38WDKqvqPeey@debian>
 <AMBPR04MB484752158FFF80FAB7D4F0E1EF9221A@AMBPR04MB484752.eurprd04.prod.outlook.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AMBPR04MB484752158FFF80FAB7D4F0E1EF9221A@AMBPR04MB484752.eurprd04.prod.outlook.com>

On Tue, Dec 29, 2026 at 07:37:43AM +0000, Sherry Sun wrote:

[...]

> Hi Mani,
> 
> Thanks, so will you pick the V2 of the patch -- which excludes this specific
> change (but is otherwise identical to V3)? Or would you prefer that I submit
> a V4 with this change removed (same with V2)?
> 

Bjorn merges all core PCI changes. Since we are in merge window and there is
time, I'd prefer if you can send v4 with this change removed and adding all
review tags.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
