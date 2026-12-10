Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915152;
	b=28ewCh8cpDjsvkAvoLgEroz68JaUOgj2oeEi0vheuN7T7JORcpaZ7dzhT+12lDfHlkxu
	 oDECCMQOl6byu81PXNRVWZ9FRewPaSpj4srgaKsqtW1oXdiL0qCq9U75VU1SrCGnSd8xT
	 ZF+pyKPOBDqc5MJtO2cC5U/MhFEAdpgSAEIoE5En5BWKpu9tblpld1KiTWNjFHJ1DQ9xS
	 tqurv3QSoBe6nn6g3MhFfF+1sj/ejr6O/mrqHMZdfDz67G5R9HjIbXrAkHUD3mE2tIwCT
	 FC4y65gee57BnZc7TgwEKk7Ys44c+vwrHRsTNJiV+E46ppgYHJ0CaLDKKb3pLf0qPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915152;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Io8KWMh60UGxAVCmY4wSeUe2UID/WN/kj37pRZ2v/1o=;
	b=I73yxjpxWtj4+ScwKjt0206pgJ4MY5OQFtIJup7T6iSe/Q2UI/XsNzRrEWSADhcnbfPh
	 fm6aHU1inUkFP8yfoz98sCEL8xQkl6PzrbGXClkvQh2fmah3ZBj7AfqDNku15psgBU5Ct
	 NNW5CfFvsHQXmunSdUi3FAn0AiCeCkj6O3UqkXcaoik8PI72MjhOsn5VR5J6KNbhTfpmf
	 nZ/s42Io3X2XxrCj97PM6/+GkprLuq0fcefre0ZnipVawZ28TaHqjqnac1/0wbVbTXith
	 Avx7HvagvXIa1LbGanS7deFp8Uiesu7nWLrzQAdxSiamKaAILoGnEfdeP5t3ggxIVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giiPdkD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E57606A31A;
	Thu, 10 Dec 2026 15:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giiPdkD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9721F00936;
	Thu, 10 Dec 2026 15:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915152;
	bh=Io8KWMh60UGxAVCmY4wSeUe2UID/WN/kj37pRZ2v/1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=giiPdkD4VGeS7y6YI5X24KrJKi9aqb7DPLMLwc9vSKTI+nhBiCFjRiOG7phuu1BgX
	 MJgJefUnIot69xbScqJzoA5Tb+bEXT1O0lH24ZJvbUK0srMMHTnlz59lrJ8RIGPM24
	 Os3kCECrRLFy95g6Q0AfAMal8lrv5veGNafdptDetXNQq68NfSdV14DaiErBeuLZS5
	 353ZQt4qLuELW5PqD702AoWYlHbHNUwS/PtTsDh3SuQkcEzvYAaaUJW1iZMtNmT/lB
	 FpQ5LyuJBf+CryQucPiSZZVKTcr8LN3/1ajrJTIYcR0gi4pP0ahC7LS+Jd+/DQWgDH
	 l5K19o8Yj39nA==
Date: Thu, 10 Dec 2026 16:05:49 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Hans Zhang <18255117159@163.com>
Cc: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
Subject: Re: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
Message-ID: <axq_zfAGb2nrKQ-4@ryzen>
References: <20261210021300.1804221-1-18255117159@163.com>
 <20261210021300.1804221-2-18255117159@163.com>
 <sashiko-outbox-259987@kernel.org>
 <40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com>

Hello Hans,

On Thu, Dec 10, 2026 at 10:31:16AM +0800, Hans Zhang wrote:
> Hi,
> 
> This is a false positive.  The Root Port MPS increase referenced by the
> commit message is provided by the prerequisite commit:
> 
> 07558df913a0 ("PCI: Configure Root Port MPS after scanning its hierarchy")
> 
> That commit (already in pci/mps) adds pcie_bus_configure_default_mps()
> and calls it from pcie_bus_configure_settings() for PCIE_BUS_DEFAULT.
> pcie_bus_configure_default_mps() walks the hierarchy with
> pcie_find_smpss() to find the largest MPS supported by all devices, then
> pcie_set_hierarchy_mps() raises the Root Port and every device below it
> to that value.  So removing meson_set_max_payload() does not leave the
> Root Port at its 128-byte reset default.
> 
> pcie_bus_configure_set() returning early for PCIE_BUS_DEFAULT is
> irrelevant: with the above commit, PCIE_BUS_DEFAULT is handled by
> pcie_bus_configure_default_mps() before pcie_bus_configure_set() is ever
> reached.

Just some friendly advice on how you can avoid this in the future.

Sashiko will by default apply your series based on the base-commit in your
cover letter.

In your case we can see that:
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7

This seems to be a recent commit in Linus's tree.

So, if you had simply based your series on the pci/mps branch rather
than Linus's tree, then I'm quite sure that you would not have seen
this (false positive) warning from Sashiko.


Kind regards,
Niklas
