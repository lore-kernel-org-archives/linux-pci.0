Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543243;
	b=tnJX1g/Dr+o5uvZBvNjntX5Lu96ZLqFr7Qgq+ZXU+t874Cm4wxHv9/KajGZl7Z3+jrgu
	 GL9rmNabWP/keSoZu5TstV68XD+Ut7r23qbsEmpzvjSEM1+4DdqgcjfB0iq3YVjmui8RK
	 yt1SFwkKWx4gk9xWI6hF0XQJSD+QIOsN2W4YXNJCqQi/duxfjcvKJVKnZRMfmWS6WEwYY
	 iHPnnZ8h3/8lpsS+ShA4JJWDr7jBphJm//Vk2qKrZ+Lo3lig9NxcRA+WzrF5GEk8rQRXU
	 W+qQ7jlR6jrfnerx1Ry+JCYubtn8N/bHRAD8+JIvVZRLmb1K0QBzAmLEQ1v2JW5FmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oQr0B9XxeVc7zBIaN/aoeQHjuTwT2Oq8e7UCSBhQ418=;
	b=manDW+3blkZXcIFc3gyP74lr3nrhqYtlSpn5a2DeOwljNk32TC0O4dniIcJhBoqLeZ7B
	 wGJacP+u9SI3jpWBfF8RMFmD9SNSNSdyMkDx5ceMWr3GMiEn/vdUKCg+B5Xeoo2EN2rIL
	 qD1FOsp4ipnERIcTr0JJXuYbQwJxCu1bbU4JqLMEwi0p8jBVPONnPlicxvnJkZ9PPOIrN
	 et8IMMhCkJvrK2Xg7p8httjDX0wkBXEDWZzD1nU7Ekl9l8w9EyQMHmObIPxCMvij/6NX/
	 pZP7TYcGiJ8EjKp/YhkiSqgUepTiPEDQQcJZCM2Ecl4c23WM5YKGJNaDZvZRvhtjo/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f93u2tkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66760606A31D;
	Thu, 17 Dec 2026 21:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f93u2tkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108C11F000DC;
	Thu, 17 Dec 2026 21:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543243;
	bh=oQr0B9XxeVc7zBIaN/aoeQHjuTwT2Oq8e7UCSBhQ418=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=f93u2tkpVedrFMjVryU2CcVPYeLSL6+/cJ2NJ3mqkLs7jaW9sALSW2J/VscKicRlu
	 CXxSINXE6rUxP02fDeUuNjBP4qexrnQ9S/WBLfh3NajasvEgjdz3asjLpiiZ+VYDlA
	 DKSHz6jlWfKXRtc2zIhrecI70GSbrm4iW6Wcn5PxRR4i5Nk3DSqEEboJzCZFar0Lfs
	 EohVSzgmT/QI71xjSOR7+WYnt+BhXXKQyP8YGaz+ovPKDuGmzPmWh5Jd7joQqty2nw
	 LO99nclHANb9PafeGFIwX4K0qdvPUFq051I3zGRnfGUwU69PziyzNRz/DUzargrAn4
	 9DT3segm+h7gA==
Date: Thu, 17 Dec 2026 15:34:01 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Aksh Garg <a-garg7@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	Chen Wang <chen.wang@linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>, Han Gao <rabenda.cn@gmail.com>,
	linux-pci@vger.kernel.org, sophgo@lists.linux.dev,
	Jingkun Zheng <zhengjingkun@iscas.ac.cn>, stable@vger.kernel.org,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Subject: Re: [PATCH 2/2] PCI: sg2042: Disable the Completion Timeout on
 Sophgo SG2042 Root Ports
Message-ID: <20261217213401.GA2780983@bhelgaas>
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
In-Reply-To: <20261214-b4-sg2042-pcie-cto-v1-2-2135fb251015@iscas.ac.cn>

[+cc amdgpu folks]

On Mon, Dec 14, 2026 at 04:06:20AM +0800, Han Gao wrote:
> On Milk-V Pioneer v1.3 with an AMD Radeon RX 6400, the Root Port records
> Completion Timeout and Unexpected Completion errors during every amdgpu
> PSP memory training. Some boots hang during the training.
> 
> During the training, a single register read can take more than 400 ms.
> The SG2042 Root Ports support only Completion Timeout range B, which
> ends at 210 ms, so no supported timeout value is long enough.

Why is this only a problem on SG2042?  It seems like at least partly
a Radeon RX 6400 issue if a read takes 400 ms.  The PCIe spec default
Completion Timeout is 50 us to 50 ms.

> Disable the Completion Timeout on the SG2042 Root Ports, as pcie-qcom
> does for some Qualcomm controllers. With this change, the Root Port
> recorded neither error in 40 consecutive cold boots, and amdgpu
> initialization completed in all of them.
> 
> Reported-by: Jingkun Zheng <zhengjingkun@iscas.ac.cn>
> Fixes: 1c72774df028 ("PCI: sg2042: Add Sophgo SG2042 PCIe driver")
> Cc: stable@vger.kernel.org # 7.1.x
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  drivers/pci/controller/cadence/pcie-sg2042.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pci/controller/cadence/pcie-sg2042.c b/drivers/pci/controller/cadence/pcie-sg2042.c
> index 265246aa18fdee98c09ccc28671138e04a77d31f..d226afdd303ac695e08122a8eb3607d7a154e046 100644
> --- a/drivers/pci/controller/cadence/pcie-sg2042.c
> +++ b/drivers/pci/controller/cadence/pcie-sg2042.c
> @@ -49,6 +49,7 @@ static int sg2042_pcie_probe(struct platform_device *pdev)
>  	rc = pci_host_bridge_priv(bridge);
>  	rc->quirk_broken_aspm_l0s = 1;
>  	rc->quirk_broken_aspm_l1 = 1;
> +	rc->quirk_disable_cpl_timeout = 1;
>  	pcie = &rc->pcie;
>  	pcie->dev = dev;
>  
> 
> -- 
> 2.47.3
> 
