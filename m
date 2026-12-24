Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120267;
	b=xeZ8e9GJfDkkcsfCkCDLZlyDVPL2NpXS6WUEnSBbWdbLSWXiuqQFoEVP6RFdlVs9Wq9p
	 uRzZ+A+fxzGRMaCPhGoA+sB5nIzYRfVntp3ockfH5XORPVroo0ew6uQexn9kZYlHYEtm6
	 EwpsGd2oTYLZU/2VI9hy5pBoGROjey9nH/4ImAhV/wix7qT0o0//j5i7Qrm+CPLkjvmf8
	 Md64EIUjOFl6+dP6E89yYh8k4qYtxNpAY4NJ+yK1TC/yVZkTqd/ncmuMnH5MtB6HPLr+J
	 gfUhjkbXhRPTEntExDw96Jxrwpvd7mHfpu2LZZ1NhvWMP45eodP0Vxw909ZRWNKwSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120267;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vcfSfqeexnHZXJf8dn5g94gGa9Ssbx7/IofPWrO/7Gw=;
	b=CgNMHLkvvccXDWgJGO0WThuSHhWonsg9w3EMWkcEBNhPVY/RjWTMYKo53V5yFsU55NJy
	 izNf2Zm2POrWGtCQuonaFF9Vsolq33chH5LpsESiPmy0Fn9+eBBQ8n5UKp0RFKekaAHS3
	 xtifojiw3FKtTW7VIJf05b1wro27U6F1tfaoCt84L6FE9vj8n3/Dx9woWqEiZqqTKnA8M
	 QoJ58ZKgTzvGD8LtbiQFso2M/VH/4MJRc+8wyKqU9zga2XaqE1wuybOJ21DjNjUc2VyFJ
	 cn1oJyxT0z3nUYW5JRPZ/25b+MB3xLEXohYWMmzUiVxaBdOrmE2IV8bEw1ZRVzhemhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mrN/8SJd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47200606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 13:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrN/8SJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1FE1F000D9;
	Thu, 24 Dec 2026 13:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120267;
	bh=vcfSfqeexnHZXJf8dn5g94gGa9Ssbx7/IofPWrO/7Gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mrN/8SJdsPr9cZ1vsUl4V4EIS5n6rxlpdj4JYkK4vP6VsaeEzWUujxlS2LM/3IRGs
	 n0GLfoEpy9/gy253Q3SjwzlUCgNGVFaZdaoA++f8qa6dyadjafrElaLYLna20trUH+
	 BXIAtCStbMYxqUl7mzZEO5G8FflEB7jpoXZJiTg+Vpnal1LQouwK6v/DtCgrmlYfhj
	 q3fwII+bfQVcHjFUNuiL6tkyGgM4LtqrJDEMDt4lPvb2y75TVdr6IiJUyy1TOS5GiX
	 7jgi+SWv92cNB0SFskloUjUw7GJ9M3aV0MGenQ4lqo7hj4pricLBN1L9a/37wJUJA5
	 IH+Jy2Rplta0w==
Date: Thu, 24 Dec 2026 19:21:00 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH] PCI/pwrctrl: tc9563: Add device link between PCIe host
 and I2C adapter
Message-ID: <ay0hx4gkkbPJF4YP@debian>
References: <20261222-tc9563_i2c_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com>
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
In-Reply-To: <20261222-tc9563_i2c_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com>

On Tue, Dec 22, 2026 at 11:50:51AM +0530, Krishna Chaitanya Chundru wrote:
> Since commit b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power
> on/off, destroy APIs"), the pwrctrl devices are powered on from
> qcom_pcie_host_init(). That path is also taken from
> qcom_pcie_resume_noirq() via dw_pcie_resume_noirq(), and for TC9563
> power on configures the switch over I2C.
> 
> The PM core has no knowledge of this dependency: "i2c-parent" is not
> tracked by fw_devlink,

How? of_link_property() is supposed to create a device link between the
I2C client and I2C parent. What is the output of the below command?

ls -l /sys/bus/pci/devices/$BDF/

BDF should be the TC9564 switch BDF

- Mani

-- 
மணிவண்ணன் சதாசிவம்
