Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837204;
	b=S7BXvEoSAnKrwC5GNiDwxdvhtS+4i4kY/8XVKzck4ZBkw9GueQx73QVUJvaTk2P35Idd
	 ZwiAellC+UZiEoLRm09+cGstyaGexjHticJxkAokUH8G0Fn+J6E2tVNw1Zjo0a6VzO/Vm
	 9mTJ6Fw6j5+htOc4VE2Utf+RNSoJ4OoWNxUjFCTqeiyDlyokqeL0wXtGWoJs8b3r3E6lk
	 aoxcapS1b29ruTJ8utMEKlvkK6ksEua/8RfcDWNoj1kf8r0aQeBkk0A0p0oidZOUEXYNP
	 rJtQhkJybEG1ZavOZF/3u/JRev2vuaZNWMWJUD+Gk3zo5H83RELwc1rJmYin7FypyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837204;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jokwyQbrfmCiUteEyVJzBnblwrrr9pxYVF2udhpvLis=;
	b=a+Ir0twighumMmNJxQ0SuaiczgnlOqZbfCUk0HxtZec/88QttuNkk3hFLmf+fE1lQlzK
	 7qqQ5FzaYsgev8kCOsAuugFyECGS3kIz/Gvh7rlgalqyY+ESu9PJmpkvArHcu+VRAmlIE
	 JK0WEjjw8Anasyd4EgHyds3lK11uz6kNSvuHU51YiAbIzIz8udrgsi8RJLpcvMkJlapxG
	 UTq1HPEXbNwzu6suxq83UxPAQUMyGE1MMOROEdc1OMFOWElbOm0dF9nHq2y6nuNbu9xDO
	 +lus7Xji70qBgEl++Pr3dGNXP//efL1Cmn+PFhPUcB8UEeel0M9kiW4g2VKO/JgzHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351FD606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 17:26:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAF11F0092B;
	Wed,  9 Dec 2026 17:26:38 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: dwc: Split iATU windows at region limit
 boundaries
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Charles Mirabile <cmirabil@redhat.com>, 
 Randolph Lin <randolph@andestech.com>, Frank Li <Frank.Li@nxp.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Niklas Cassel <cassel@kernel.org>, linux-pci@vger.kernel.org, 
 Han Gao <rabenda.cn@gmail.com>
In-Reply-To: <20261124-dwc-iatu-boundary-v1-1-03c8e58514e1@iscas.ac.cn>
References: <20261124-dwc-iatu-boundary-v1-1-03c8e58514e1@iscas.ac.cn>
Date: Wed, 09 Dec 2026 22:56:35 +0530
Message-Id: <179683719521.82809.4653772308533275733.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=801;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=QooAMqDIj/L7pJMKhLAVaEV9dG5vRbMZO9BpjhFkqJ8=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGY9NgpK0zP3FfxBGtgNCrOYe+7Wdkzz88il7N
 LCS3BZN3SiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmPTQAKCRBVnxHm/pHO
 9VI/B/4hEYO1cliK5DBK4EA/CvQQAFXJmJiaDGim1w9HPBV4Jcg+Zf26Kq1SHymlnxGogOiyQqX
 wlF+1Rsip+AEotDC+C+Oiq8YIEUCLYq/EgEjejt/+Eh8hbUG2NKZWzXtnDFmTlDlq7qKlzHnqcb
 ew/Cyk4Al2y0ksm9DqEmcofzQdgrqALTDJJrguBgVPtAgpSa30Ufqn/k18KHb4MDXeY33+UP0V8
 g91piaHj9/zg4RmXuSrfbsjnVP+Ia7syTPX0uryhiAYqTqpnE6E+VIbwjpjQ+PmfVNINCdv66Gk
 qQBU1uTMJP0k/TSKjKtsMn34zFg7zgiLxKe9Y/0GhSWhY0Rw
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-24 03:29 +0800, Han Gao wrote:
> dw_pcie_iatu_setup() splits a large window into region_limit + 1 sized
> chunks starting at the window base. If the window doesn't start on a
> region_limit boundary, the first chunk crosses one, the iATU programming
> helpers reject it and the host fails to probe.
> 
> Stop each chunk at the next boundary instead. Inbound windows have the
> same problem.
> 
> Fixes: e9a5415adb20 ("PCI: dwc: Use multiple iATU windows for mapping large bridge windows and DMA ranges")
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
> I hit this on a Zhihe A210, where the config and I/O windows sit at the
> start of a 4 GiB aligned aperture and the memory window follows them.

Could you please add the error log to the patch description?

- Mani


