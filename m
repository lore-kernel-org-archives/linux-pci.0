Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373596;
	b=RaSyz9ICkhnGluRvzgnSYhKeqE9YKVPv14gdl0gegxoeCL66CMdPK6NuZFtm0APaa1Bk
	 Mhkl0QlNOuW6XTAqW4kIhBeb+tbKMV8SFCLDHZHyGHPwqojexfUTmX4ik3ft2PpMLxMQM
	 //X4Sy6N8V/pkzqcsJ/yhcYxMp3b8iuf4sBXmgGlsY747XFKlR9o/+dButzXVeNKfVWHG
	 OnrQ6UVjHmcsIe3kNFqUqV1nAGeYHjzu5zUeqd6b/vtY+FdR3XijVpcvdYimlVkYIalgx
	 znRPmzxttfGJGxoTfLb1iyXZjAAd+Y8DY6KDwr1Xtygax68O4YZjkzQefF2wf0zKUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373596;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4+TCxVQQGoHgItGZ/o2tzOZCSp/31RQPFD2wF3C+9Nw=;
	b=HrXoJdaMsyk/H3jG0R4G1UGE8xM/rKioW/W0IZv+pZ/98IZQv8hTSpCNJeUO1ZhQRVcP
	 +ZhTt3g6keDnvidmNix5Rd9TKPpEg3A6shAo6Q4HJNexWW0SuMaflxI5zZIWJZOBuzR9H
	 Rhpu4ubSk0YVomGsN65G3FEnDZGSVg9xp+RfqSD5B5Zc5bGs4F111jNqknAwoyQqvNMwE
	 TX5zgkq8GcClRZZI+cSyjnWn3XFAQGuvYxja94u/KiCxYK7OrZlitDEmA+UjZCwHk3vzd
	 syNAtVxcU67IOtyqhL94kQcFjSBQAe7+qor88x1POOuYCqklRS5EVASKS/B1+81RC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7am42k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D0E606A31D;
	Tue, 15 Dec 2026 22:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7am42k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5895C1F01564;
	Tue, 15 Dec 2026 22:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373595;
	bh=4+TCxVQQGoHgItGZ/o2tzOZCSp/31RQPFD2wF3C+9Nw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Eb7am42ky/7BlsGWceRIEELq6hWekrlJWUnYx3zS327tX1vCkh++2DN430szuUZLc
	 xzkZM8RZklSv8VuSIPoXuI2BIQC3Xao7yQ+GWQO5TBIkWRiFwvuvRHL+KnPPTaTwG3
	 w21ZvugAZ14oVZG74oDvmIu0IYmPYLc5V36F2SWkV8Vw5XZOZcIYU33sFPj1M8gZUS
	 FDTzZI5AcoQPkP1kBXUkCy9fNBxqeGEtHtwEDTeXUCPtd+X6Uxj5bGKBE5WJ26rScl
	 yzX7phHQvokXfPsBYoMVuCFuJrYhwfrzSsg5N0jNEUwhgBMr1xpKijwnDuqGI1FUR0
	 jkPLu1FeHVdYA==
Date: Tue, 15 Dec 2026 16:26:34 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Hans Zhang <18255117159@163.com>
Cc: bhelgaas@google.com, mani@kernel.org, lpieralisi@kernel.org,
	kwilczynski@kernel.org, thierry.reding@kernel.org,
	ryder.lee@mediatek.com, jonathanh@nvidia.com, robh@kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v3 0/5] PCI: Encapsulate pcie_link_speed array access
Message-ID: <20261215222634.GA2615267@bhelgaas>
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
In-Reply-To: <20261112022405.1230200-1-18255117159@163.com>

On Thu, Nov 12, 2026 at 10:24:00AM +0800, Hans Zhang wrote:
> Hi,
> 
> This series finishes encapsulating the pcie_link_speed[] array by
> converting the remaining direct users to pcie_get_link_speed() and
> making the array private to probe.c.
> 
> The pcie_get_link_speed() helper was introduced and accepted in the
> v10 "PCI: of: Remove max-link-speed generation validation" series, but
> a few users that were added later still index pcie_link_speed[]
> directly.
> 
> Changes since v2:
> - In pci.c, extract the PCI_EXP_LNKSTA_CLS field into a local
>   lnksta_cls variable in pcie_link_bandwidth_mbps() and
>   pcie_bandwidth_available() so the pcie_get_link_speed() calls stay
>   readable.  This addresses the readability concern raised by Ilpo.
> - No changes to the remaining patches.
> 
> Changes since v1:
> - Rebase onto v7.4-rc1.
> - Use pcie_get_link_speed(), which is already exported and
>   bounds-checked, instead of introducing a new to_pcie_link_speed()
>   helper.
> - Split the pci.c change from the other core conversions, mirroring the
>   split between v1 patches 1 and 2.
> - Convert probe.c's max_bus_speed lookup, which v1 missed.
> - Convert the Tegra264 and MediaTek controller drivers, which were
>   added after the v10 series and would otherwise fail to build once the
>   array is no longer exported.
> - Split the two controller conversions into separate patches so each
>   driver can be reviewed independently.
> - Make pcie_link_speed[] static instead of only removing its extern
>   declaration and export.
> 
> v2 series:
> https://patchwork.kernel.org/project/linux-pci/patch/20261108094034.679945-1-18255117159@163.com/
> 
> v1 series:
> https://patchwork.kernel.org/project/linux-pci/patch/20260315160057.127639-1-18255117159@163.com/
> 
> Hans Zhang (5):
>   PCI: Use pcie_get_link_speed() in pci.c
>   PCI: Convert remaining core pcie_link_speed[] users
>   PCI: tegra264: Use pcie_get_link_speed()
>   PCI: mediatek: Use pcie_get_link_speed()
>   PCI: Make pcie_link_speed[] private to probe.c
> 
>  drivers/pci/controller/pcie-mediatek.c |  2 +-
>  drivers/pci/controller/pcie-tegra264.c |  6 +++---
>  drivers/pci/pci-sysfs.c                |  2 +-
>  drivers/pci/pci.c                      | 15 ++++++---------
>  drivers/pci/pci.h                      |  3 +--
>  drivers/pci/probe.c                    |  6 ++----
>  6 files changed, 14 insertions(+), 20 deletions(-)

Applied to pci/misc for v7.5, thank you!
