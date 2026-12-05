Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491523;
	b=w2ytF6DsUfGfn19AvtDBBHjJZXgLd/vmss2UGW1XMJH+Gqgdm3yiAr4ONmDVSs0DvTHq
	 LaFnd0AfvMhLAHQA1GPKIPjEtZRAh6BZdQdcSeqj8z+UG26+6Oo1/JeqWSw+Bbm2Lao1R
	 qkk4e7+xQYo1R81Wm4tlc6vRdkNVtyDawOhG5fjpQrSqI7zT6d0gWOxjWM1upXBCWMuxw
	 XATI9sIpJ2G3BbffucYPftxEm1DtC7szoGP88P3zCxR0MWZZUEH0vIbP/evcr28wMASSQ
	 yEB4oqamG7ZAYkOVzbtlkS78FgUKUXq8MduhNXgB5u71pkEJU0gUcDMuO2Wbyk9GFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
	b=qVOi3PigkXnJ5OhgGaYUm0wA6rpdzw9xbZ6JlONRl/ZXtL5zjtYT464as+DM103y1O8w
	 c8BSvLP7hIaBfiDNrXmNcFy4BcNL285ZUwS6zzzlBqhub0MPY+Am77wyoKLnUAaPZkL5c
	 C8tEq5jlGq+lhiCTL2y4YM6Y6hCbv5A25YQoTE+nzJaw/jVTkNucFHRhkID7CeR12XMJF
	 KFRE/Pog+ElKcP8r1u+/Le3Ux1ezaYrwE7+CyCksFtsXbNHPaJfIg/NtJ29SCj1zC7UN2
	 DLtOlHGpo8YZ5uOwL6cFvuih1sRslB2difZKnERn315tlp3jY9DlcQ2dnp/4zFe4vBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs;
	arc=none smtp.remote-ip=95.215.58.237
Received: from mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DAB606A684
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 17:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DAB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs
X-Envelope-To: linux-pci@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491520; v=1; x=1797096320;
 b=I+f8xPMslJhDd7hVaLQt4avpSTopt/zczfFRRcQofPNsBCin9KNrfLW/cX1c7CXkAtYj3cjI
 FHV5gzU2MguhXJU2gE/N8An8gNKueO+GvNGTAcXencmHmn/cbRDOL+5YbREoitKuoy8zyMjyhRy
 BmEE/saliVIGal81739t5Sco=
X-Envelope-To: linux-pci@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 831316b2336dfab0;
	Sat, 05 Dec 2026 17:25:16 +0000
X-Mizu-Trace-ID: 831316b2336dfab0
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, david.m.ertman@intel.com, iweiny@kernel.org,
 leon@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 bhelgaas@google.com, kwilczynski@kernel.org, markus.probst@posteo.de
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5/7] rust: i2c: remove the unbind() callback
In-Reply-To: <20261112005455.1224352-6-dakr@kernel.org>
References: <20261112005455.1224352-6-dakr@kernel.org>
Message-ID: <1796491510449.3251c715df864fa786afb370f6daac9a@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:16 +0000

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
