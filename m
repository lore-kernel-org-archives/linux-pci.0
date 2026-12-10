Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868733;
	b=IRHB9ubR6wQNCFUMI9oDkAhAdUeMLsB1pct2vwTOHM4ZtBYd65OwmwtX04Ob2OzbwOVN
	 izU9y00z2Fr5omPX4PlTXU+FCydO0Azq5vuzHiwZIAwyIG3yaNBPn/mREeGALDYBtOo+a
	 WdLmk+12kN0nE+7KMzJDD0M7+noWUenbjYOvhkZuRTGkJodGpenpjnYAk/Crdj9HcAjt9
	 3ZgEhyEHKutLmJPcF9GG9AlNwMhC+TcFkbmHlUq8Gh5hFIiEfQ6aE4iWKO6tfOtKuE2v/
	 wbsIuWdRq4tb+/awKvCRVaFCZYdYwWUC7FpNTW5maAWUYU/IMY9SNSKhWgmDMbr38Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868733;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=f1Bz9CAIZDcCc40ewmHeWYoLTc0r4RMWZTuSk0kTctM=;
	b=wvk0ptk0O71ZUD+ZwcXXizkBEQ8sVyguauRp1EI9r6Vs79B/6GGZ+4LQyvwVyt6ufj2q
	 rPo+6I/r6rClktvT01ikzqWokukI8blOKfuAVoOmsQV6ZaHiwTat/eXO2DsmN84Taw/Rn
	 mHRDyw0g5SZ/Me0NxS2BBzb9FCAmQQDrqktUg8K5gkpTOcWDnDVrOn86Gx6Cq+g40p0vO
	 FKoiAhv/xB1HZAuInZ2caZ+iBbUh7lhhz6F6Vz8Elai3LAY6ylg6zB93ghIvJN9Zk1Pv1
	 4ODLN60b+IolfBFPxvUZLDSVqitjFMyiTeH7gqj/baPhDGMJ+gh/haq4k2JMgdlFwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAfdGpeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B782C606A325;
	Thu, 10 Dec 2026 02:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAfdGpeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764A41F00936;
	Thu, 10 Dec 2026 02:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868733;
	bh=f1Bz9CAIZDcCc40ewmHeWYoLTc0r4RMWZTuSk0kTctM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kAfdGpeBvV1W1UQ+miI0AUN2vZUr7Hidb2ODKfj4TgVIY6WKNasmPnTgcT/8x2sA7
	 7z67wtmxGiRGVENi8j138lUn5sK2nySPkg92PznJ+Hiy+QmkcZVH/+zUWs4mJgM2yG
	 fUUoN/FkH7CzbvJNdbqlbSf2WVV6wfkwBt1onZJEFDrIDzY0w27f4Acl84xBTuSgD/
	 A2NMiwkb1DXo2j5ZZVFmIhNuvfnxJqfyY5sSLTJWe4lwl05OxW75spWoaLCDVZbE9S
	 2GyYeNvq2wDQv68kaVAaDgh/mWeYmNnzQLcd8WeKYO6Vi+0j/1sv4FOO9ktyyxmH0y
	 J1icodGu/+znQ==
Date: Thu, 10 Dec 2026 07:42:06 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org, 
	conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
Message-ID: <axoKN-bLfnp7kWyM@debian>
References: <20261105212412.591931-1-elder@riscstar.com>
 <axehCAXfsI3j_eNP@debian>
 <82563915-b13d-4846-85b7-34ff42833790@riscstar.com>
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
In-Reply-To: <82563915-b13d-4846-85b7-34ff42833790@riscstar.com>

On Wed, Dec 09, 2026 at 10:25:38AM -0600, Alex Elder wrote:
> On 12/8/26 12:18 AM, Manivannan Sadhasivam wrote:
> > On Thu, Nov 05, 2026 at 03:24:10PM -0600, Alex Elder wrote:
> > > This series fixes a bug in PCI devicetree handling code.
> > > 
> > > If a PCI endpoint function is represented in devicetree, and it
> > > implements a PCI endpoint bus, its ranges property must be created
> > > dynamically.  This is because the PCI function's BAR addresses are
> > > assigned during PCI enumeration, and a static ranges property cannot
> > > assume a particular static BAR address matches what was assigned.
> > > 
> > > The solution is to dynamically generate a ranges property for PCI
> > > functions defined in devicetree that implement a PCI endpoint bus.
> > 
> > Irrespective of the binding comment I made, this series looks good to me.
> > So FWIW,
> 
> And irrespective of Rob's comment, I will be updating the
> binding to remove those double-spaces.  I'm going to send
> a new version of this shortly.
> 
> If we can agree to defer updating "pci-ep-bus.yaml" (and/or
> another file under Documentation maybe), I hope this series
> is close to acceptable.
> 

Fine with me.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
