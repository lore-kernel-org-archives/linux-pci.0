Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919563;
	b=I1/vuW0krnGdMoEWGC0RhzGdYINtNGkxw/K8o0WEGo5aeOyvp4GBpBgjLx0720SuEcwm
	 /iX0Fl8Jv/u/IiMbILemIns4Pprs/MOGnuL9GMqWC/x7jORpQx4h9RlQN0SNI8AJLs37v
	 82SYmYODF8r2L7AULDPopDHpllOJBON+qFjpAjk7l94bzdHaqOa2QTiujr8Kxu2ptQtBu
	 vS3ct4fYxnTpUMmMvlnCmeMbH8G7WQsAos+LFIJ5RNtGD/I0OS0syIFbRblD3TvsbWU+V
	 6qWhes4Evz5Ay7N2/9PkXl6PNl1/bh4/zQqtCFTEPXtTPnKuXl93wiWOY8uCYvX792A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919563;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=m+51RXiScjRaWXU9jLdKHMpfwSVPX700hrPJBPK/ClY=;
	b=bsgIJw8KcNvgULQXKH4vTrttHfJYPTXsFGUDE+SeFSbGlgE86xrMyPUZFoes/PLiA3Jf
	 N9VwZ8C7rSNAX/6SicBInvXVO2mP+Zd7cR7HbiBs26TwG363Wlc+XTUTlpzplSDtW3Qes
	 G1ESewqQCyT7+vxyFIB+UEJHnk/48GcbzlWCJsE5xQ7gptN5wOFgxJgr6Wv/MVS8y3ELu
	 QHlH5Dg77WA48norvMDE37v/nfZhkno1OljbUoMfGjnkZC02Hwk7SqjOFAJiT6m+GVYaa
	 trPZoPNgzF0NVDHlRCPrvckN1HAfLeSgWfPXH5llKFUwI2Qa2/hGlpEb3FTxx9SZq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT2H9UHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784BA606A31A;
	Thu, 10 Dec 2026 16:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT2H9UHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAB01F0092B;
	Thu, 10 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919563;
	bh=m+51RXiScjRaWXU9jLdKHMpfwSVPX700hrPJBPK/ClY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XT2H9UHUOzNn6SHG0IP7iww6wf/jXnCPGuKe0edZ68Qb5W7+9dJOZbe1Dbj5i1m2d
	 r3ZqJ9ngaM/FL9QavQ7BPptf4A9LESZAqBBCCV3w3b/9kRak2d6/j5HurV56tOkfK5
	 PbM2rJvbmwN4n28JJxEgkQLTJqIvK/cvldyV1Unwr2TBhjMXe7oHiMWh9DrD+035m2
	 FO7KjJIy0MOLZntdJdt6B1284GtvDvzg4NdFKZKcwAjehPc4EI+9xhF4/ek8ljjVTb
	 QYk5AJAeXyil2skox8UDtFvZdEWfdrty15uELScG5MObZZc7JnATZRgEeQ1yo5169m
	 IvTiq+v+2E9/w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Ziheng Wei <zihengw03@163.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261208032959.50429-1-zihengw03@163.com>
References: <20261208032959.50429-1-zihengw03@163.com>
Subject: Re: [PATCH v2] PCI: endpoint: check epf->epc and epf->sec_epc
 under locks in pci_epc_add_epf()
Message-Id: <179691955943.831484.1245270857845305110.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:49:19 +0530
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Tue, 08 Dec 2026 11:29:59 +0800, Ziheng Wei wrote:
> pci_epc_add_epf() checks epf->epc and epf->sec_epc before acquiring
> epc->list_lock or epf->lock.  Concurrent calls binding the same EPF via
> configfs can both pass the unlocked check, allocate two function numbers,
> and call list_add_tail() twice on the same list_head, corrupting
> epc->pci_epf.
> 
> Acquire epc->list_lock followed by epf->lock using guard(mutex) (matching
> the lock order in pci_epc_linkup() and the other EPC notification helpers)
> before checking and updating epf->epc and epf->sec_epc, and hold epf->lock
> symmetrically in pci_epc_remove_epf().
> 
> [...]

Applied, thanks!

[1/1] PCI: endpoint: check epf->epc and epf->sec_epc under locks in pci_epc_add_epf()
      commit: c8cf10973093312db38b33bcae9e427dab303b83

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


