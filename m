Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869669;
	b=g1qCT0Lo7Su2xXh/kTMqk3dbh1oiKc3NyK82TNyskwD2/zY8ZX7gHtkw9cmnEwwCWJpL
	 ssS+iYfSWfdpXw2f0VMSDIcDLS7sGyXegDajETkcoc6pZPsd4aWPn2L3sUMs9jR+TZ7hB
	 u88zyykOJnkx1zAEx5z2gO2UH1jK0r5w6TBPCn32T5HUW+1hCvtatD03jEDMDlbc0Y2tH
	 9nppiQYnWlm/sKuA4W0wZQQCvXKaHDAgyUa3h7R+ZaWxSHv08waBLPjLSLejCEnRUL6lt
	 uITXh7J7LSq5BTGu7bBqczuKaNlCv4O99+QmLQXkCRf7weTWXKOKH3HhA9wEvjqmYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kJiSP6INRCS/NB7sg7NqhNp1h7hdZb3j4CDo/+fWD8c=;
	b=ltUccVJSMVFpO8Ouqd+DYEEHCISGYsXPxXPB1NzTRaFmWdXXQRgN2fOlfBxzYtGe/3kk
	 X5HsOZWftSsElQYyZBiBMh5P3v6tevxDNU5qdXupH5E6+u7VvWDhlPLRSWseewQrTDdxH
	 lU+LmUtRRR3y09XZOnv26nIzS9SYwIHOrL/eTEBA4gONOd1NKaaaekfhzkjjPFC1sKYIU
	 JLAjTuMZDvAeL9wmQ8w2B2QD7HMLzzUtIMtnmbXYDhkpLGtSyCUoYhyzVPZ0LQCSkpeXG
	 HoskbkiMvnztvoZe/y0WP0ipG7ilPR9wlU+Ys4vf8A23VHubF1Y3GhlPqHBFlRqKAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfdO7+JW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9643606A33F;
	Thu, 10 Dec 2026 02:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfdO7+JW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D774F1F00A06;
	Thu, 10 Dec 2026 02:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869669;
	bh=kJiSP6INRCS/NB7sg7NqhNp1h7hdZb3j4CDo/+fWD8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LfdO7+JWghHn4R+x7ALfDyz6sMoO70365oMCoFAkk2H0sAzZF6eP/a4tWDHEoz4J9
	 iZFkgYKmqIY1TtfFmgVXlZ19Yi4ylY+k16lZsipdWTwEYV8aidcXwr8sfdZyUVKaQt
	 xXYEagyi4LTlw44aR1vbWUK4juDOmvJ0FkRMtsZZq8JxCN6ee5G8fa1pIFXDkA8QTj
	 EJdN4ZFdJCC3uxsqQlfPSRW7sLg4QXj9bvjei6NMIZtsyUHdhq1ghablWjF8H53IZw
	 zHi5wBSnWUOHq2nsqVYA30AXYQ10U/f9hp/AH36n/+RWNEF/i5O2sCMS8gbbSS5Ce7
	 5obOYCjqmpcWg==
Date: Thu, 10 Dec 2026 07:57:42 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <axoK7e9-zaAP_O3J@debian>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
 <179682183969.82809.15287481215543039766.b4-reply@b4>
 <20261210-re-mani-meson-pd-1@iav.lv>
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
In-Reply-To: <20261210-re-mani-meson-pd-1@iav.lv>

On Thu, Dec 10, 2026 at 02:23:41AM +0200, Igor Velkov wrote:
> On Wed, 09 Dec 2026 18:40:39 +0530, Manivannan Sadhasivam wrote:
> > This dance is not needed with this patch:
> > https://lore.kernel.org/linux-pci/20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com/
> 
> Agreed, v2 drops the flag and goes on top of your patch.
> 
> > Why does the driver need to care if the power-domain is present or not? It can
> > invoke suspend/resume without it too.
> 
> It can, but I can only test SM1 (ODROID-HC4). The other boards with PCIe
> enabled are all G12B (Khadas VIM3, Banana Pi M2S/CM4, MNT Reform 2); I have
> none of them, and without the check they would enter L2 and power the PHY
> off in suspend untested. A device allowed to wake the system from D3cold
> would then be left without a wake path: the meson binding has no WAKE#
> line. If someone with such a board can test it, I'll drop the check;
> otherwise I'd keep the change to what I can run.

If the binding doesn't describe WAKE# signal, then it means WAKE# is not
supported. So you do not need to worry about breaking an unsupported feature.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
