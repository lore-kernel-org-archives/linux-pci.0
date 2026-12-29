Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545120;
	b=pTeThSVONuPZb2jdSMdVqeaSgaTCV+V1W+F6P4EJE38abbkARL086Dod7Rp4itgos3g7
	 sMuNl6oLYBxGJD/UYs46JRIqs7NHqBAMSoMAk4lYvqWRY6XagMZMdklFZvCsz+TaLaLsG
	 /yQg7+s2scvdnd17FvLzGi7SsU0xzcWJsPqiHXJOSycq69kdGBoRmkprUQAVmkCA+9tXD
	 a/jA6Umzg5V79P1pRzmBCaM1oeQFUD8vEOcpEPzQ/LTnOkNB9Gn9vMxxbKQpWSjWYaHwF
	 HPk9kbqsIsXe6v9l1Lms9ML17+DlgjA95MN9hSfhdcPHsvjk70dtNWbu5fOnk/fVe5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545120;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aEPNjIffHpW2yh0MZM+rcilP9g8Yuul6/kBg0X37Gm8=;
	b=NSYNY/Ispo4LfpMxsdeF3chhdu3qVPAG7n8mkOWit/YB1CHjbrSzjlKPma+m/T9ADMV2
	 YhyqKPW7Av0mAnxRzQKLi/Qjsr1Ap0oD7FE4Uq6xmFn0LapYQ9oK+Hg5JvO+vyVS1EBjA
	 lomEtsBOUpy8+TO0TsqY3NR0uuldZtiWBNs7L3wuUsyjBVcaJysMpIye5kbZrOQsNkz3L
	 +KDasTJMnzR8F+s+2B0TeWYsEX3fUDft+O2oBIbsSQz1MY6AcjJKjm6OXbxSD1iCh/JdC
	 wrkKwER/53YY2uStSGLgaY+RNmY2Cf/LwTPtaOgu5s8ZV4rHvMeG1f4+rXyFZS/gVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYNQfNlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DCA606A31F;
	Tue, 29 Dec 2026 11:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYNQfNlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145F81F000DA;
	Tue, 29 Dec 2026 11:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545119;
	bh=aEPNjIffHpW2yh0MZM+rcilP9g8Yuul6/kBg0X37Gm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SYNQfNljWajfC1ZgmGiYpQVdW0bhX8Qq+IajWZCN4fhJtXtm3Bzn6Yf4nC20aCYzU
	 AYVSLSnDN9ukT8Dx7YpUBbZdxpTIvV1zzNXyN9K4ZVFEMxzglpBctAa5l3vu70ITjZ
	 dDRPnW6eSOe3xx5BEQd8h86P/tnwKsMWA+SXVdTGZM/OvmF685XkqfBrJB/lxJ0+sa
	 LFA/ujQf4rkL86ZIMtOoANKOADGd6+BYQf9rhMUAy1OUCrVzIDfGi1uog2CuTArdjm
	 nhj9Dc+Ijw3rmN7195pxdkL42YJO4RQYMJcU+cBfiPvcxeis/ZpHakXbBiiHTZOzGX
	 SnIyxU1zzRTaw==
Date: Tue, 29 Dec 2026 17:21:51 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Aviv Bakal <avivb@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel <doebel@amazon.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Zeev Zilberman <zeev@amazon.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] PCI/PM: Keep hotplug ports out of D3 if they
 can't signal PME from D3hot
Message-ID: <azOezurf9UoEZolU@debian>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261229072854.2096869-1-avivb@amazon.com>
 <20261229072854.2096869-2-avivb@amazon.com>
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
In-Reply-To: <20261229072854.2096869-2-avivb@amazon.com>

On Tue, Dec 29, 2026 at 09:28:53AM +0200, Aviv Bakal wrote:
> On runtime suspend pciehp masks the hotplug interrupt and relies on
> PME to resume the port on a slot event. pci_bridge_d3_possible() does
> not check whether the port can signal PME from D3hot, so a port that
> cannot is not resumed by slot events.
> 
> Return false from pci_bridge_d3_possible() for such native hotplug
> ports. pci_pm_init() computes bridge_d3 before it reads PME_Support,
> so move that assignment after dev->pme_support is set.
> 
> Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
> Cc: stable@vger.kernel.org # 7.3.x
> Co-developed-by: Zeev Zilberman <zeev@amazon.com>
> Signed-off-by: Zeev Zilberman <zeev@amazon.com>
> Signed-off-by: Aviv Bakal <avivb@amazon.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
