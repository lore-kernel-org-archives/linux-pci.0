Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118834;
	b=z+eQr28wwyPPs3L1yll9PKDF+81jKU8kL5tIgHgYEIE4E4scjvdDeKcY+S0E/OpzFQW4
	 ct+fcR+wbMVxAB6WcSfaPFlzSA/TMmLbxpPiR9DkK11wyTiSID5fpuqBvwJEjsxS0/uwX
	 nXUXmU1QN2MfK9QhMPltx2Sx4+9+1nioWdj/vyU0CcPZxZtK1mE29TLDrl84lnwgIT2V0
	 Pr4KUr4p9zcMo3EVr0Q5SWCyqYgPSoKNfcFlbSpJ6Fgf8zzSu/gxShhMg2g+foY9cjb3x
	 K+sfRRmsT+zUxCfmaff35v+jPtEf+siW6rtT18CrMyGJpu/I4tE/mM90uWR405iQMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WR175Nrm1rFTF0GBcXpj0z4O+f9kxpojZvRcWsmK65Y=;
	b=IpzrOIa4aL3Wi0Ahu/pkruUVygejZ8v0HToJ+sl8JbZTWT/KQJG+93tree8f6HblT+35
	 C/PPfNZOl5XsfcrRfqZoG4ZnRZk6InsRf1ytQa7NycyeY1Vry1HVacMOIlHfg0HSfZRmD
	 RHWzLAc8pYm5fDwk8ZU/8ONQKLJ2f90DFLTZKs7nUTfQgC8X7nHS7AJbwf5YiQpyzDUwG
	 jgQB0d4SgA9kUOQKAAKHQrKGOvlyE+dTx/07Nky02QgLdCw6MucNup+zncwm1iQOnWtm4
	 t4ILIdxE89assSGTLqG8l9EykzFm5W5+2d64gmiR0aThmCKkONsmolXwpLqgRqrUOhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kjCZgG/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54A1606A31A;
	Thu, 24 Dec 2026 13:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjCZgG/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0193C1F000D9;
	Thu, 24 Dec 2026 13:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118833;
	bh=WR175Nrm1rFTF0GBcXpj0z4O+f9kxpojZvRcWsmK65Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kjCZgG/niSU9Lkk0Ty2wqwrUQqbyrLtTCf0HomdMf7l/TUy9J6ptJR6xnCEKKB2JC
	 pOj9J4ZCLZTROwDMxr4HCNemnna+x5QEol6GAMLlquO4Y7SEo96j0aKIbyiwIPJ137
	 AfNlUD4tugktyssqWJ2XeL1X73lmQkp9pPXwyvfhW/PXYqpqO10mia0K5V1lIf4T/i
	 OaVfRuCUnukqoqA2CTlydvwyswoGpdmU31YmTcE53V6JQg+YNHpVElx1/WHDcjNOmp
	 xIuT5tZ1An9nWYKamoPkVcp7kLtwxwirxMajyieFijsDcmkAqBzQsEaXxLvjttEYoE
	 YOiW5/buc1lTQ==
Date: Thu, 24 Dec 2026 18:57:00 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Koichiro Den <den@valinux.co.jp>
Cc: Marek Vasut <marek.vasut@mailbox.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-pci@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Alex Elder <elder@riscstar.com>, Arnd Bergmann <arnd@arndb.de>, 
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Jingoo Han <jingoohan1@gmail.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Randolph Lin <randolph@andestech.com>, 
	Rob Herring <robh@kernel.org>, Sherry Sun <sherry.sun@nxp.com>, 
	Siddharth Vadapalli <s-vadapalli@ti.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH 1/2] PCI: dwc: rcar-gen4: Replace pe_rst GPIO PERST with
 GPIO reset aux driver
Message-ID: <ay0djXYytu6WOlRw@debian>
References: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
 <18b4e960-caa1-48b0-a5aa-f3585274787d@mailbox.org>
 <auNPg8kAs2_O2_9R@ashevche-desk.local>
 <d71a988a-988e-4769-8966-0ca54eb00528@mailbox.org>
 <aywDS90g-zKpmVJW@z790sl>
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
In-Reply-To: <aywDS90g-zKpmVJW@z790sl>

On Thu, Dec 24, 2026 at 02:40:58AM +0900, Koichiro Den wrote:
> On Thu, Oct 29, 2026 at 05:19:35PM +0100, Marek Vasut wrote:
> > On 10/29/26 2:52 PM, Andy Shevchenko wrote:
> > > On Wed, Oct 28, 2026 at 06:27:36PM +0100, Marek Vasut wrote:
> > > > On 10/28/26 6:21 PM, Marek Vasut wrote:
> > > 
> > > [...]
> > > 
> > > > Bartosz, alternatively, I wonder if there is any way to request the
> > > > reset-gpios as reset controller reset here already. That might be even
> > > > cleaner, but I don't think there is anything like
> > > > devm_reset_control_bulk_get_optional_exclusive_and_also_request_the_gpio_reset()
> > > > or devm_reset_control_get_optional_exclusive_gpio_reset() . Maybe something
> > > > like that could be added to the reset subsystem instead ?
> > > 
> > > It's already there, if I'm not mistaken, one describes reset-gpios in DT,
> > > and reset-gpio driver takes care of this.
> > That part works fine, but please see the DT snippets in the patch, I have
> > both resets/reset-names and reset-gpios DT properties in the same DT node.
> > That is why I need this crutch.
> 
> Hi Marek,
> 
> I just wonder if it would also make sense at this point to move 'reset-gpios' to
> the Root Port node in R-Car Gen4 DTs, following 1af156149d9a. With PERST# as the
> only reset described in the Root Port node, I think the "crutch" would no longer
> be necessary.
> We would need to fall back to the host bridge GPIO for old DTs (somewhat similar
> to 250eea5c06f5?), but we could still drop dw_pcie::pe_rst in favor of something
> like rcar_gen4_pcie::legacy_perst_gpio.
> Please correct me if I'm missing something.
> 

+1 for switching to Root Port binding.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
