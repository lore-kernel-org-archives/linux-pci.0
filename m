Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796497623;
	b=be2h3ioEX3U8PMrfgoJUFi7pI7/Kq+y3RVqyT5fGOagtR/HzsrCYaAKhSDzSfIItYVi5
	 Pd/EUihCerJVKOPn5sWDFHlTcghsc9GlTG5slJQ018n+1TFDSvfOZJdbtKM1ueF0142ue
	 bKm711LC/vHwL9zAymgnevGn4/jWtBvUEYF2k5f20e+YPxAjYzTG6DBp3NBzAv/YO18Wt
	 l/bkylR6tm21Bif4PWFIPoR7wbJMq+MVE/1e/Bpf9qrI/oGtgD4VNPTBk3fJ+cibzCB9o
	 4D4dS9GjGFT7tHG8tseF0wyJsSwj/87PJ3q523PTyBmPmKVCLatyZhglYhK379QBorQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497623;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=;
	b=DnylF1sHDvjRa1Tjbrwp0cB97nKDMwGak/DrLb8y4ncdi6rStOhnswwcfnk6Vu1XtRFQ
	 1msx0iJSrFcbZzQx+aAnXxHRD4MipjOdBXIYyZ8Yyv7WAly8w/LWRtZvjcL0/U5RqXajp
	 hVt0ewgVWkTzZuO32WlHLmaYoAjG5NMkN9q/hspjCl83ItksqIOJG5Glvr9u+Hp2m4ceB
	 10GMWknji3/6bPCD62WNrU4pXUcGSoq07tnJBHtUIOmmySY4TEA0SsqK3wk2+P/OtioYQ
	 yCoWMLz5jDpOfoVnJZmcVNnKctFLSUzyqkT00L4GnplXNvMBCtA49QCJegvvnJgT1rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BT8Uznzf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDEB606A31F;
	Sat,  5 Dec 2026 19:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BT8Uznzf
ARC-Seal: i=1; a=rsa-sha256; t=1796497578; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IXKUgD7von0SGm7Uf5ytrgJxOT/kmVIWjTZ+4n2YcuiqQzHp8ZZemP7x6yHqKQraHMW8DsHo7QcqTXiwD0ODpONX0q69NHD7H57FMDb4sJ0Q/UvXvNikGRaTVFqJ7ihY5YCjnQaUJVzs1W7px3PiVAp95lPlRQdKZnhRKLdS42A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796497578; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=; 
	b=PpipvutRaKaIy1vF26YZx9iFTTAF5+eSTMJesovzFhSBdmllUS9wB6LjAHL8Du/9oS7WZVGc+aDWJ+lxV0qe6jYLR7M97UbBCnrLTuxsKaj0iQsIXAQGOkl8hc8xZaiF8MSOzO8iwePKJWwK/77xD7nPEeOQgpJxx5QVFwJpBVc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=BT8Uznzf7uM/nUso5A1zWak4F0p/fNQVkv2q7yZydbmkluw8v5uBZcWOgkT2aoe3cX1Cp4WT0uxohFbnM/cf2lMAbxw3MpQAXDyvAyuO/9nHbCffRt4XjDHfII9+zXqJcTOHrwk6CirxB4uoau1mzNpVn9+63Vz55PPqw9jLtew=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796497576501736.2092759093401;
	Sat, 5 Dec 2026 11:06:16 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 6/7] rust: usb: remove the disconnect() callback
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261112005455.1224352-7-dakr@kernel.org>
Date: Sat, 5 Dec 2026 16:05:57 -0300
Cc: gregkh@linuxfoundation.org,
 rafael@kernel.org,
 johan@kernel.org,
 david.m.ertman@intel.com,
 iweiny@kernel.org,
 leon@kernel.org,
 ojeda@kernel.org,
 boqun@kernel.org,
 gary@garyguo.net,
 bjorn3_gh@protonmail.com,
 lossin@kernel.org,
 a.hindborg@kernel.org,
 aliceryhl@google.com,
 tmgross@umich.edu,
 tamird@kernel.org,
 acourbot@nvidia.com,
 work@onurozkan.dev,
 igor.korotin@linux.dev,
 bhelgaas@google.com,
 kwilczynski@kernel.org,
 markus.probst@posteo.de,
 driver-core@lists.linux.dev,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org,
 linux-usb@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <E9FD32AB-0B63-4EFB-9441-1A2CF84C0E0B@collabora.com>
References: <20261112005455.1224352-1-dakr@kernel.org>
 <20261112005455.1224352-7-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Acked-by: Daniel Almeida <daniel.almeida@collabora.com>
