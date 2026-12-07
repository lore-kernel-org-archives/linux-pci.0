Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639151;
	b=qrQUW+Rla8cQJT5WF44qArNuqbqWB1c6AVX5oxIhziKrHoSvUNOzqhBizvGDI5KWtOgQ
	 sRiEgK6r5Q4oULAcEzbVTM7bZWsIi8PW56/VX/GeP/VdjJE+6pXaQcec92r2R0m0kofO0
	 lABS9cACUyEObMbOTjaNrdG4Q6A/yUI0n15ywYlz14IXAf/g+6rxsLo8hZ8VOFbq3qEK1
	 Bof58oUItB2kAAq0UBbeUnjCNkzOX+OaNkFKFFijyxwyIaE44EAn3x3BorUSqYNQF1GJw
	 ojoW7yG1eWkNmWMK1TJDqQsRBuP8vxXPdwTmygA7Id5yJDK7yzs+yoygaXdbX06JzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=k8KyonBdHdC72n4i8rZYFD7R3qtsRRWhu6hiodVTK+U=;
	b=s+D7WHoTLBdXwcoF6cUpXfcXSiW5R8QESzQi4p7KT+yn5M/pDlJWp2/L7YxDWmLNdr3W
	 z6G27qA6QQ3RP9tSVwuREmXi27lboWZ86gxNJKxhFc5d4ra9AFTXwSKgTZ9w+aTUcFYdi
	 WdBbjxun465e8bBxJ49XCnSsPiwLKvdDohnrfRns2eGlYRzDBh4dmF2Y8rzrmqTR6OiUL
	 8UuUVTR/uNsWJL9lC9WELJx3G+SjPyjXorQfuzV9X407Or5qMXxlab7My97oVHTIVBRC5
	 om6NnkrarrsIsex439LtY96etgqaAiiUKqEobS5WyIHg5kbRuVjb94NEZN0ZOxClEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvfhJ5wj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592F0606A334;
	Mon,  7 Dec 2026 10:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvfhJ5wj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306031F00936;
	Mon,  7 Dec 2026 10:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639151;
	bh=k8KyonBdHdC72n4i8rZYFD7R3qtsRRWhu6hiodVTK+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KvfhJ5wjsOytFLCLWexCeFhtJQooAkvkvH6j/mSgAsqZSbQaBx3smn/uAkt74niB4
	 E9BuMvZOSUULFy+drfGbaGc9teTKatik+S0T6jEUlIGR0Y1+Ok9QjUN11gBoRwjbNY
	 0PrlXFA6gH/GkFcfPwixDEKNjtMVZ5eALYxdZCvXHwuVjRihVlEa5ySsZrYa6cXxiY
	 SA7srA4qQXklt1ltaN/LIR/aPgg3jdfMLeIM/vdjRzoddzU+O6BycjUgWPAu+Omv37
	 TZIJJNdqjSnn/fSt2/NlcSm4zSSmtZzRN/QFz5wnpThg+JSMKhvPTy9lRNgzgN7gfH
	 wU51NUa2VnVNw==
Date: Mon, 7 Dec 2026 15:55:42 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Claudiu Beznea <claudiu.beznea@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Magnus Damm <magnus.damm@gmail.com>, claudiu.beznea@tuxon.dev, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, stable@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v7 02/14] PCI: rzg3s-host: Fix runtime PM handling in the
 NOIRQ suspend/resume phase
Message-ID: <axaI--t5GXiPANzD@debian>
References: <20261019065025.2146539-1-claudiu.beznea@kernel.org>
 <20261019065025.2146539-3-claudiu.beznea@kernel.org>
 <179562477303.5580.355686478965853081.b4-reply@b4>
 <f4805e08-06ac-4668-a081-668b180422f2@kernel.org>
 <aw0ilS-KC-QhAx9T@debian>
 <30b8a78e-6c0a-4c82-9992-82db173fda1b@app.fastmail.com>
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
In-Reply-To: <30b8a78e-6c0a-4c82-9992-82db173fda1b@app.fastmail.com>

On Mon, Nov 30, 2026 at 10:59:11AM +0100, Geert Uytterhoeven wrote:
> Hi Mani,
> 
> On Mon, Nov 30, 2026, at 08:18, Manivannan Sadhasivam wrote:
> > On Thu, Nov 26, 2026 at 07:04:28PM +0200, Claudiu Beznea wrote:
> >> Genpd should also enable the power domain before this driver's probe().
> >> Genpd calls genpd_power_on() through platform_probe() but the clock power
> >> domains implemented for the devices that uses this driver [1], [2], don't
> >> implement genpd .power_on()/.power_off().
> >> 
> >> On platform drivers probe:
> >> 
> >> platform_probe() ->
> >>   dev_pm_domain_attach() ->
> >>     genpd_dev_pm_attach() ->
> >>       __genpd_dev_pm_attach(dev, dev, 0, 1, true) ->
> >>         if (power_on) {
> >>           genpd_lock(pd);
> >>           ret = genpd_power_on(pd, dev, 0);
> >>           genpd_unlock(pd);
> >>         }
> >> 
> >> 
> >> pm_runtime_resume_and_get() calls genpd_start_dev(), which is, for [1] and [2]:
> >> 
> >> genpd->dev_ops.start = pm_clk_resume;
> >> 
> >> This enable the clocks for us and is what genpd calls on its own though resume.
> >
> > Ah, this looks like a broken design. A genpd power domain must power on all
> > resources required for the consumers to work in its power_on callback.
> 
> You are talking about powering the domain, through the
> 
>     generic_pm_domain.power_o{ff,n})(struct generic_pm_domain *domain)
> 
> callbacks.
> 
> Claudiu is talking about starting the device, through the
> 
>     generic_pm_domain.gpd_dev_ops.st{art,op}(struct device *dev)
> 
> callbacks, which are called from Runtime PM.
> 

Ah, yes. I conflated these two callbacks.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
