Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545425;
	b=AwlxNpCIoA4YtZMGL3iuZR5MdOFkCAqdZBvfCwSgkhYjgLHlq62qmlWk9jrVPqum07t1
	 t52NiG69bHVWGIUZKQufkOCQlqjxglHlt+vQHeHQNnuNE5HIr1C8ZAv+E//yQ4F2JKGOv
	 VpJsXTH+UsbuGMxtAbtFKFjioIS7OkHKH3ydSmmgENA7dy78djV66sJ/VLf7qpvcPSDMS
	 EmHK5+17XCGseypHQuqYhia4vkdOMeEuvxQBhmdRsCfY+baew84Jf4vtZnRqO7kofh2wI
	 YvFiNq8QfYAQkUxg7P//FwisdkbTECrvuwR7gDyhUvKYHBPgUNFlCtC3ygtxrQ+35Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545425;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=IOe/QyT80OKjU9mCoqIkqrfW85kxPpJmsZTxLPpjW/A=;
	b=VIPs0Tud3yzP921NpaaR7cJESYNJ+DqbV9UgolaewUYGbXaMXRM3tT9fycq6PINrHIYM
	 y0DRMm00sGISCcHKtQF+8/iWD0QRcMakr/s5c949jomqNdN6c5WZiAXYrIRsPpNIN5IfZ
	 50Qudmqfn97YgbKMS54qnAnsAryH+M3qcZ1gXDQMs7KR9VHu5I7haEoQwcQD8+Mhdslig
	 nWyfwNitKzyCeurZDxWUO9UW3cbGT2iILhjohXXxbjx/eUhM1UA3417MDkoAXqGKbPtyK
	 +REVP4IwyxL1X3BpJoLYsdhHXB6cttZ0L+3pwPW3nsSqLTAs3b/Cau9ZNH+gUpPK57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0KPhhM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792D7606A31F;
	Tue, 29 Dec 2026 11:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0KPhhM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D001B1F000D9;
	Tue, 29 Dec 2026 11:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545425;
	bh=IOe/QyT80OKjU9mCoqIkqrfW85kxPpJmsZTxLPpjW/A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o0KPhhM43xucgFW/e7TaTDFRuyk7VIUDB33jFMWRdzaZUx2xdlwvxiC7eZWUnF0f6
	 Sm4NM3kW3/H6bVOtO3og2UO6owpgEW9JZPSomFC7JpdWuCRaZAJrwB2CH3cOXTMCA8
	 keXaepOaHH1xYxUn06tCXWD5eH2XuJWtcPyAhwT/RwU/V7C26U/VAylSyIF29OWIi6
	 tRXmGQKjqld8XJTMSYyRwh3kNV20yuCXaROqngtytoxPgi62ifgA4h4XHwP/eqHbGu
	 MCzaxHU7BDlNUKercsDkpp+x4xeB7YjvT76FIWsbG7YCyl26Ib7yfkRUHfBEu7rVIx
	 Q2wdBZYUZmLBw==
Date: Tue, 29 Dec 2026 17:26:57 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Aviv Bakal <avivb@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel <doebel@amazon.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Zeev Zilberman <zeev@amazon.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] PCI/PM: Keep hotplug ports out of D3 if they
 can't signal PME from D3hot
Message-ID: <azOe74oxQKKE0D3X@debian>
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

I believe this tag is not accurate as this issue existed even before
d4c79b63d82d. A recent x86 native hotplug port (post 2015) suffered from the
same issue before d4c79b63d82d.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
