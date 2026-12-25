Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217543;
	b=QnBLLYEfe7Y+ryA5XFZMMVc6LOVDGBtW4levqIQo6GBYVKIAhQdWJ3NbWVpA0usfpRaB
	 7zgyDMnfVJuH0EL89HgP7cu68FGzRhTR/OKaPzgqDZmgpd4YjfcggQlb46da4ps0Is1HJ
	 PMDpUyvDoV6yiiq0dx1380YQAEPTqd4vk3xA40MyzPZEeIP1oYLFDQAJb3hkmJ/0VEqWA
	 EooWvzFQ7AKrRnz8d07vgfx+3g8fCC/Y4itlmD5B9iMYBhjlL2RMuJw4buhFeAGp/mylr
	 5Zv7oOZFkYj0gxSqBtSa+fMQzT95HgnuTQj0GwPL1Q1aj6rBXo4iaAY6IZeQmdD8mPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=g67XyjaVJdwYJ07cJ1GqIOC7HeJKkZQiYdzCyCiRrTo=;
	b=wA6NS7R7Ahc+f7syDOL5GAGaoY8fq2cNSCrYcxAdGi8TeqjgSbl5ASeoaQN1uZL8ulC5
	 1/qBOk+aSlPviXqrNDg9VWMs55kTJfDOKFuz6z5gcMMMUPmWUbEHbz9OW7F6DYC9eB12Z
	 HizVy2XVZMe2rHDJdwI/RJ9PeW1zlEI2Itrq/udqhjhdjPtF5U0/AOIv5gvghCDyx0hZV
	 L5gawPfihS+e0Bsu1VVakjY6PZqJ63U5KvwnXndeoXBfuAVmgC34SZTy6DDFifyWSgbV2
	 iMTq4bylb08hxevRNZfvikAfTenwfzX8bCGN2ISvoVz5LZDv7ThOZm/G2Gsoe+OLqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow81T6Gm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E06606A31A;
	Fri, 25 Dec 2026 16:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow81T6Gm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02BE1F000DA;
	Fri, 25 Dec 2026 16:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798217543;
	bh=g67XyjaVJdwYJ07cJ1GqIOC7HeJKkZQiYdzCyCiRrTo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ow81T6GmdExD1YcQ6DoiriCj2vD+pfMnV2vn9FVx/r4H241GzU9KJbyDicAfzRA4m
	 EZNYzce1UHUmqcEsby1gTSN7S7TWzz3GFZ+LTYjOf7A9O7IIF//a9H4wKnQhuX3DpZ
	 MmViYe4bphK8si8yDVVePlHMN/rEaRNNxy9FEOIaMyp8B3W0KrWfdA31jpo+mPTB7n
	 yJqiGg/jpcLX5J3h9iJ9MwF/PplbXGNiBMDbVFCEfK2xS+aqZak0+MGG+XsjIj1REu
	 xXRRTkeNP6q0G/g3TA7juqKmEmCP8MRLFluTJGf/lFrN44iB8tB3VMnQi5iBMIm9pf
	 RigNd7ZgN3b2w==
Date: Fri, 25 Dec 2026 22:22:12 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Message-ID: <ay37cId-OC_uU1oy@debian>
References: <20261223210358.GA4064065@bhelgaas>
 <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
 <ay1laqjLLcimnjYA@debian>
 <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>

On Thu, Dec 24, 2026 at 01:56:35PM -0800, Linus Torvalds wrote:
> On Thu, 24 Dec 2026 at 11:22, Manivannan Sadhasivam <mani@kernel.org> wrote:
> >
> > The log in your revert has:
> >
> >     pcieport 0000:40:03.1: PME: Spurious native interrupt!
> >
> > I don't know the bus topology of your machine, so I'm going by your description
> > of a device behind a suspended bridge.
> 
> So that's what I think is going on.
> 
>   40:03.1 PCI bridge: Advanced Micro Devices, Inc. [AMD]
> Starship/Matisse GPP Bridge
> 
> The things behind that bridge seem to be just my GPU - an Arc Pro B50:
> 
>   49:00.0 PCI bridge: Intel Corporation Device e2ff (rev 01)
>   4a:01.0 PCI bridge: Intel Corporation Device e2f0
>   4a:02.0 PCI bridge: Intel Corporation Device e2f1
>   4b:00.0 VGA compatible controller: Intel Corporation Battlemage G21
> [Arc Pro B50]
>   4c:00.0 Audio device: Intel Corporation Device e2f7
> 

Thanks. If 85658db5ce93 is the culprit, then the PME must have come from the GPU
card, not from the Root Port. But since it is not certain, I'll stop guessing
and wait for your testing.

> I do want to point out the "I *think*" part. The problem hasn't
> happened since I rebooted with the revert, but it could have been a
> one-off.
> 
> And I haven't been at the computer (although that AFK is exactly when
> it did seem to cause problems due to it going into low-power mode).
> 
> Normally I'd do more testing and try to reproduce this and actually
> make sure this was the cause. Not today.
> 
> So that revert was an informed guess. It seems to fix things. But
> "seems" is important here.
> 

Understood. Happy holidays!

- Mani

-- 
மணிவண்ணன் சதாசிவம்
