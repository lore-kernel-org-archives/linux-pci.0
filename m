Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.248.49.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109167;
	b=nbjXrwYsj/n74v6XPzp4MQ3/kHH3lYFUFKUnn0qfJYcjcJK4IvlyHHnO4x7GD3T3XwiY
	 7gFA5rBlpMIy1f3elr16pMRT9oHFLxOq0FrAfOvyrEJPEuYj0YzVNpFK53RWLRBydpfzh
	 Lt5KrcjSCTtx+A5aH3qxydkc3sOfG/gBoTb7SMp2kdxbx5stBcLCFHmpqMzo3T+pAqqw0
	 nCNb37BkIfhH9fQr8GteQ7SOPsEjblas1TWQkshiCAy4U8qtjDfbKrMQCQe6JQFTiBzc3
	 aON047CS4UcbWr8xd9PStSFH81dfsw7pJVUCuSm4sudA/baiO2sUvudLzXuSLT6yB0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109167;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7CaB8p+8tKKbPRXHGl5r46fdNEiK3JFw7XOQtgdl4Gc=;
	b=OVPtp/kCwIbuNS/PIqjBlPODdG1VNQt3mk8ck/Ti9hdnjY36SihwZg13auzaYsF3a/x1
	 jK9FPkK7WWY+17DyuUhwp27oJttXBzr2EavaGCZfmxx+SghRHXBk9mgaEEYirIMRx+MUx
	 UImB30qjArEU59tsoP3YUsgI+Gy1L7w3ZYpUjOZ4GQbdGgvnmYBnvhDdAZrmxRVv7DRUr
	 Em/qz+NkIL9dyV66VvYfm9OauiOw7TgCTurKQQ3zTRyHtepOz7zBzQ46hUuQOxANFk/6j
	 i/1jsW1SnMnAdJX83+/t3LAZHLyEpz0quFshy2YFOmH9Hw9+SuGmMA+lJhPWrLXQ+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=socionext.com;
	spf=pass smtp.mailfrom=socionext.com;
	arc=none smtp.remote-ip=202.248.49.38
Received: from mx.socionext.com (mx.socionext.com [202.248.49.38])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30752606A334
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 07:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30752606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=socionext.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=socionext.com
X-CSE-ConnectionGUID: 2/CCztYCSmixl89QUjD4gw==
X-CSE-MsgGUID: kjO7IhC6TY+pAndGiw3lqg==
Received: from unknown (HELO kinkan3-ex.css.socionext.com) ([172.31.9.52])
  by mx.socionext.com with ESMTP; 01 Dec 2026 16:12:32 +0900
Received: from mail.mfilter.local (mail-arc02.css.socionext.com [10.213.46.40])
	by kinkan3-ex.css.socionext.com (Postfix) with ESMTP id 74BDB2068E57;
	Tue,  1 Dec 2026 16:12:32 +0900 (JST)
Received: from iyokan3.css.socionext.com ([172.31.9.53]) by m-FILTER with ESMTP; Tue, 1 Dec 2026 16:12:32 +0900
Received: from [10.212.246.29] (unknown [10.212.246.29])
	by iyokan3.css.socionext.com (Postfix) with ESMTP id 0981910D843;
	Tue,  1 Dec 2026 16:12:32 +0900 (JST)
Message-ID: <8ad64e84-bd13-4379-b2be-2f6c89461202@socionext.com>
Date: Tue, 1 Dec 2026 16:12:32 +0900
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host
 removal
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 mhiramat@kernel.org, p.zabel@pengutronix.de
Cc: robh@kernel.org, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Content-Language: en-US
From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
In-Reply-To: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/11/30 1:30, Guangshuo Li wrote:
> The host driver leaves its chained handler and INTx domain installed
> when host initialization fails or the driver is removed. Detach the
> handler and release the interrupt mappings in the host deinit callback.
> On removal, stop the root bus before releasing the controller resources.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7e6d5cd88a6f ("PCI: uniphier: Add UniPhier PCIe host controller support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/pci/controller/dwc/pcie-uniphier.c | 38 +++++++++++++++++++++-
>   1 file changed, 37 insertions(+), 1 deletion(-)

Thank you for the patch.

I reviewed the changes and they look reasonable to me.

I also tested repeated unbind(and port removal)/bind cycles of the controller
on the real board like that:

   cd /sys/devices/platform/soc@0/66000000.pcie
   echo 1 > pci0000\:00/0000\:00\:00.0/remove
   cd driver
   echo 66000000.pcie > unbind
   echo 66000000.pcie > bind
   cd -

And the controller was reprobed successfully and the root port was recreated
without warning or errors.

I don't see any obvious issues with this change.

Thank you,

---
Best Regards
Kunihiko Hayashi
