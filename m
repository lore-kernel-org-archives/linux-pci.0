Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869883;
	b=kpGugtlFvRn9HX9wyoT3rTKMGkosiHSxzifbuFcOxl3IxipARZY8VWfmpPeNCayEpMVC
	 PrWikLc0tgCdLkCnzOTfUb5/TUn/vRYsuHkmU/ASc7GOjrnvca5KDbjWd+PnvS3vTH1Hb
	 stvfiH5xlV3Lqd/OgY9iKrUQzM3EQUhSgShZpgkm/J+QCQDZr8iK6tGXdNZWBPgESA0En
	 nWd6VBAFCVIDgH7Bx3qSr9PoByvj5xq9LZROg+iTTjQQDFA8lkxYilJ7pDoG8RCNtSchA
	 hwLDI/KliFFAA8wmEl0leycHBS0YUhSglou5pJPQjCTcyJRRgk/U5Fcon96txbilPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869883;
	h=DMARC-Filter:Received:X-Originating-IP:Date:X-CM-HeaderCharset:From:
	 To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=c3qmhECF9jRwmeQ1NJeeKIaKNaXwGPeiJHN9N6HkRA0=;
	b=mL9Z3WhnIt1BR5x/m/6FwtkxDE+kX7iDSmyaeol1KfdgP4wAamrWlHKat61vey+YqQJN
	 3LG8MdELGxxqN5sCFSw6K+Be4lhzGVYgi/w8FKKJL/Tm0gKrhdzpDiojfUstcUm/LB9Mc
	 VCoXI9aWTZNe8a0umhsAnoJf6zXQZQFeLiEfxRxkDBrpAGKhkpSYn68NZ2PtXpJ9M5Te0
	 zrYvByEGoxxzwgF8164RkFw/XHONLSbNKLzFP/L99EZ9MHa8uvVL3rfBJFFmfPIhYPlWB
	 HIrStMcjkuSCtD41TU/Q+PhQWJaxV20BELkb3Y3GAXBL+ElYbWUnEjL+cr2jGzuAPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.37
Received: from cstnet.cn (smtp37.cstnet.cn [159.226.251.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B14D606A336;
	Mon, 21 Dec 2026 16:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B14D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from huanggaobin23$semi.ac.cn ( [159.226.228.94] ) by
 ajax-webmail-APP-12 (Coremail) ; Tue, 22 Dec 2026 00:17:48 +0800
 (GMT+08:00)
Date: Tue, 22 Dec 2026 00:17:48 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: =?UTF-8?B?6buE6auY5b2s?= <huanggaobin23@semi.ac.cn>
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: bhelgaas@google.com, linux-pci@vger.kernel.org, tj@kernel.org, 
	lukas@wunner.de, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.1-cmXT5 build
 20240627(e6c6db66) Copyright (c) 2002-2026 www.mailtech.cn cnic.cn
In-Reply-To: <cd8421df-39ec-4e53-8bd0-b71a60c415b0@oss.qualcomm.com>
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
 <cd8421df-39ec-4e53-8bd0-b71a60c415b0@oss.qualcomm.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <196d6f26.76ffc.1a29965148e.Coremail.huanggaobin23@semi.ac.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:tgCowABHymUsUSlr7pEBAA--.10750W
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiBgEIDGspK2INfAACs7
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

SGkgS3Jpc2huYSwKCj4gU2luY2UgcGNpX3N0b3BfYW5kX3JlbW92ZV9idXNfZGV2aWNlX2xvY2tl
ZCgpIGhhcyBtdWx0aXBsZSBjYWxsZXJzLCBoYXZlIHdlCj4gY2hlY2tlZCB3aGV0aGVyIHNpbWls
YXIgcmFjZXMgYXJlIHBvc3NpYmxlIGluIG90aGVyIHBhdGhzPyBJcyB0aGUgcmVmZXJlbmNlCj4g
aGFuZGxpbmcgcmVxdWlyZWQgc3BlY2lmaWNhbGx5IGluIHJlbW92ZV9zdG9yZSgpIGJlY2F1c2UK
PiBkZXZpY2VfcmVtb3ZlX2ZpbGVfc2VsZigpIGRyb3BzIGtlcm5mcyBhY3RpdmUgcHJvdGVjdGlv
bj8KClllcyAtLSB0aGUgcGNpX2Rldl9nZXQoKS9wY2lfZGV2X3B1dCgpIGhhcyB0byBiZSBpbiBy
ZW1vdmVfc3RvcmUoKQpzcGVjaWZpY2FsbHkgYmVmb3JlIGRldmljZV9yZW1vdmVfZmlsZV9zZWxm
KCkuICBPbmNlCmRldmljZV9yZW1vdmVfZmlsZV9zZWxmKCkgZHJvcHMgdGhlIGtlcm5mcyBhY3Rp
dmUgcHJvdGVjdGlvbiBvbiB0aGUKcmVtb3ZlIGF0dHJpYnV0ZSwgYSBjb25jdXJyZW50IGFuY2Vz
dG9yIHJlbW92YWwgY2FuIGNvbXBsZXRlCnBjaV9kZXN0cm95X2RldigpIC0+IHB1dF9kZXZpY2Uo
KSBhbmQgZnJlZSBAcGRldiBiZWZvcmUKcGNpX3N0b3BfYW5kX3JlbW92ZV9idXNfZGV2aWNlX2xv
Y2tlZCgpIGlzIGV2ZW4gZW50ZXJlZCwgc28gdGFraW5nIGEKcmVmZXJlbmNlIGluc2lkZSBwY2lf
c3RvcF9hbmRfcmVtb3ZlX2J1c19kZXZpY2VfbG9ja2VkKCkgd291bGQgYWxyZWFkeQpiZSB0b28g
bGF0ZS4gIHJlbW92ZV9zdG9yZSgpIGlzIGFsc28gdGhlIG9ubHkgY2FsbGVyIG9mCmRldmljZV9y
ZW1vdmVfZmlsZV9zZWxmKCkgdW5kZXIgZHJpdmVycy9wY2kvLgoKSSBhdWRpdGVkIHRoZSBvdGhl
ciBzaXggY2FsbGVycyBvZgpwY2lfc3RvcF9hbmRfcmVtb3ZlX2J1c19kZXZpY2VfbG9ja2VkKCkg
aW4gdGhlIHRyZWU6CgotIENhbGxlcnMgdGhhdCBhbHJlYWR5IGhvbGQgYW4gZXhwbGljaXQgcGNp
X2RldiByZWZlcmVuY2UgYWNyb3NzIHRoZQogIGNhbGwgKG1hdGNoaW5nIHRoZSBzYW1lIHBhdHRl
cm4gYXMgdGhpcyBwYXRjaCk6CiAgKiBkcml2ZXJzL3BjaS9jb250cm9sbGVyL3BjaWUtaGlzaS1l
cnJvci5jIChwY2lfZ2V0X2RvbWFpbl9idXNfYW5kX3Nsb3QoKQogICAgKyBwY2lfZGV2X3B1dCgp
KQogICogYXJjaC9zMzkwL3BjaS9wY2lfYnVzLmMgKHBjaV9nZXRfc2xvdCgpICsgcGNpX2Rldl9w
dXQoKSkKICAqIGFyY2gvdW0vZHJpdmVycy92aXJ0LXBjaS5jIChwY2lfZ2V0X3Nsb3QoKSwgdGhv
dWdoIGl0IGFwcGVhcnMgdG8KICAgIG9taXQgdGhlIG1hdGNoaW5nIHBjaV9kZXZfcHV0KCkpCgog
IE5vdGUgdGhhdCB0aGUgcGNpX2Rldl9pc19yZW1vdmVkKCkgZWFybHkgcmV0dXJuIGluCiAgcGNp
X3N0b3BfYW5kX3JlbW92ZV9idXNfZGV2aWNlKCkgcHJvdGVjdHMgYWxsIG9mIHRoZXNlIGNhbGxl
cnMgYXMgd2VsbAogIGlmIHRoZXkgcmFjZSB3aXRoIGFub3RoZXIgcmVtb3ZhbCB3aGlsZSB3YWl0
aW5nIG9uCiAgcGNpX3Jlc2Nhbl9yZW1vdmVfbG9jay4KCi0gQ2FsbGVycyBwYXNzaW5nIGEgZHJp
dmVyLWNhY2hlZCBwb2ludGVyIHdpdGhvdXQgdGFraW5nIGEgcmVmZXJlbmNlOgogICogZHJpdmVy
cy9wY2kvaG90cGx1Zy9vY3RlcF9ocC5jIChocF9zbG90LT5ocF9wZGV2KQogICogZHJpdmVycy9z
Y3NpL21wdDNzYXMvbXB0M3Nhc19iYXNlLmMgKGlvYy0+cGRldiBpbiBkZWFkLUlPQyBrdGhyZWFk
KQogICogZHJpdmVycy9tZXNzYWdlL2Z1c2lvbi9tcHRiYXNlLmMgKGlvYy0+cGNpZGV2IGluIGRl
YWQtSU9DIGt0aHJlYWQpCgogIE5vbmUgb2YgdGhlc2UgdXNlIGRldmljZV9yZW1vdmVfZmlsZV9z
ZWxmKCkuICBJZiBhbnkgb2YgdGhlbSBjYW4gcmFjZQogIHdpdGggYW4gZXh0ZXJuYWwgcmVtb3Zh
bCAoZS5nLiBzeXNmcyByZW1vdmUpIG9uIHRoZSBjYWNoZWQgcG9pbnRlciwKICB0aGF0IGlzIGEg
c2VwYXJhdGUgcGVyLWRyaXZlciBvYmplY3QgbGlmZXRpbWUgaXNzdWUgdGhhdCBsaWtld2lzZQog
IHdvdWxkIGhhdmUgdG8gYmUgZml4ZWQgaW4gdGhlIGNhbGxlciBiZWZvcmUgaW52b2tpbmcKICBw
Y2lfc3RvcF9hbmRfcmVtb3ZlX2J1c19kZXZpY2VfbG9ja2VkKCkuCgpUaGFua3MsCkdhb2Jpbg==

