Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489713;
	b=AWiCuYsFrJO0lF86So5ncqlGJ9VAdbUHHk+89rcyFb6/vuIxui3bkuGi8M69Hj5S11iW
	 XMj3FlHPdoGjqb1eLDmL082MEpoL8OfMNWefK4MgHM0wgHIOhfofD00Z6mfH6YTu6aJZ2
	 gD2oFChijQNDULKnwYlaR5XWdtQOL8lo3jB0epzd7MDLws1EPcKbcjUm2YYuLrznwD5k1
	 ZE33xVbGFKaCLYMqfpFGcfYY2FOKdJhbxnZOvQGTd15xReMnviCrGV8CBmpJnNwkQ8nLA
	 Xu2FzQBQoRK9MwaLPk8gmnADFe8KMvUpLAiTiZ93gw5WU4fvza7Rj/rq06w4YsMqGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8b/asTrpp2KghF+aHRe268M44q47IucChGsk7XPiqTc=;
	b=w+J223+gflVd5HpXNGyfL8K1f+aoSNioz3ZJC2ADgoLxS+ltrI1rP7djluqWGdnwdcrh
	 hAA5EsrOmZrjPyjEnQu3Ae6/wZSlH0Gg+z8iFftUCkkJNd/1ng3QdNYLxW3rltBz/X3/B
	 BS8MotNfEQIQfurtakewu7xw4nwiDJhn62BF8hBggr+GrImTuW7iDSMy8haIJv4JrtiUH
	 oWNkPHK5kvMwJnlF0iKfhVk4Xviy0XIgHMIrOQe3sjhXxhpnD75WMcukTnGOnvaCcLZ46
	 PJM/+IkGZjXIQcsHtBRuTsAWsLOfEOINBdTyH6foXxbWG/+eRlVAJtSmg2zevCKF4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8MHUKsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A674B606A31D;
	Thu, 17 Dec 2026 06:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8MHUKsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0571F00936;
	Thu, 17 Dec 2026 06:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489713;
	bh=8b/asTrpp2KghF+aHRe268M44q47IucChGsk7XPiqTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F8MHUKsPvE+JTRXjeFVB+zTjDvn1SqL6G5R7zXZnsKTU/Cw+0jAyit8zUmuNaz6n6
	 ZW8/QkyGsAZcganp+E0KmaVAsx4kAxF05vVxMae6kaBoMaEc8V21s/LqRkl9DVKwuC
	 bLQgiDDiqAdFy46vlAX9qCFuIKciOIhvCqn9UPhBsNukvj22EJ2iH6clbhcVpQBo3t
	 LaIU3K03ap59z1cXcEc+JNx4VlO6QOKGnwM/GWSCyYsvtcZT4neA++nddjabmNvAxr
	 0lcaUsKhZiZ4s6QLR6llOzqd/Dp00aZMPWhhIP+d+cJ1P5LIotboMLnKwoUU9uYvqC
	 eYgwCXwZIM6rQ==
Date: Thu, 17 Dec 2026 12:11:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <ayODANTynIlnSsRh@debian>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
 <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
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
In-Reply-To: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 10:11:55AM +0530, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/17/2026 12:33 AM, Igor Velkov wrote:
> > On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
> >> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> >>> On SM1 the controller sits in the PCIE power domain, which genpd
> >>> switches off in the noirq suspend phase.  The driver has no PM
> >>> callbacks, so the controller comes back unprogrammed and the first
> >>> config access to the Root Port after resume hangs the CPU.
> >> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
> >> domain.
> > The flag is per domain. genpd requires an always-on domain to be on at
> > init, so meson-ee-pwrc would have to power the PCIE domain at probe on
> > every SM1 board, also where PCIe is disabled, and genpd would never
> > switch it off. Setting the flag only when the bootloader left the
> > domain on, as the driver does for VPU, makes the fix depend on the
> > bootloader.
> I would suggest to see this series [1] and incorporate genpd patches, which
> allows the controller driver to decide to turn off or turn on the GDSC to your
> series.
> 

I hate using GENPD_FLAG_ALWAYS_ON in GDSC providers as it always keeps the power
domain ON, causing power drain even during suspend. But I do love to see
controller drivers making use of genpd APIs like dev_pm_genpd_set_hwmode() to
dynamically control the genpd state.

That being said, making use of dev_pm_genpd_set_hwmode() API is not
straightforward as it involves modifying clk, phy and other platform drivers.
So for the time being, I'm OK with the implementation of this series.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
