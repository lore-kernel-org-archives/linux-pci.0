Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422849;
	b=eIxg/2YpI5ALZ2+Csg6vlebEuuzWE5LfIW/7KXcZg3G0KA7leOpKIUk229PuebkE6mEr
	 78XVI/I6GU1pMiqSbwWFUYMmYOhVhmkkHjG2l0AdZQQAo+X67/aWCk1/8/A78CNO8a1N1
	 NCYDnnOMRjjC0tYl5z8rp5jilbCytRMRYqUS/dr4ZIwLcTsMQrMvukhDZq5BBa/Z6kic4
	 iEcks+QbYwP2gPyODfhGtVMHMsO6va1zlbAg60HY41uWKZzTCg2VHUvShuXQL8ZeJ9voS
	 3pZUv3OTfE2J4+/OQAk5MS0VvfU9R1YbtqXQVWvSLT+MlVIS/AVq7XgS+vam1w4MUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422849;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=/HfMZ+YJ+GyAZtu54sYi0DezsCtlwlDCX2wy2h9p0tQ=;
	b=A1KMKwcOJF5WjbhZDrIgNfBSUrR/1Dy8PXp+zgih+bCBpiP8fzCtqGc7Lfwtrbf1ZTDd
	 ofRgk6yMQDXYgAWk+nT45rqx4XTMDUws5n6t+B6B16m62fYNku7SPR8vPOqk6+5pUtsVZ
	 r8rORvTAoB9+RL3hERPBZrhEqgmoWkRKRP7vEOln/MRptI14JPIuaYaPk4ZkVLkTUJB2a
	 N5M7i28Sd1rME+IXKMOqHw7vCBSP5XMMCICFy3K+o8rZuRRK9Lx5CIB7GI4Q3fJRwTYnN
	 V2oi+qOTLaXhYN+eApc4NsPHjLt4XqPINnUPWeC1hOun/El93kuMxBlhKO8oa4zKnGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fnCUXZLe;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E7B606A31F;
	Mon, 28 Dec 2026 01:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fnCUXZLe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=/HfMZ+YJ+GyAZtu54sYi0DezsCtlwlDCX2wy2h9p0tQ=; b=f
	nCUXZLem43ddY6qP4whVB2ulGuYSv61IXJ3kRPUOIjv+yiU0wXPGoi79jmhSeypw
	KkO45FreAugerQ8OJyzmg5sr62iqxLM+tPAw06NLYMTEsftUALso5QwZDx2Pg8qn
	O9zn/OqdSD8wRKXH65+EkL40hzaROQAa3fzdi3dNsE=
Received: from slark_xiao$163.com (
 [2408:8459:3830:d47d:41cc:7e2f:ab38:9a1d] ) by ajax-webmail-wmsvr-40-120
 (Coremail) ; Mon, 28 Dec 2026 09:53:40 +0800 (CST)
Date: Mon, 28 Dec 2026 09:53:40 +0800 (CST)
From: "Slark Xiao" <slark_xiao@163.com>
To: "Manivannan Sadhasivam" <mani@kernel.org>
Cc: "HyeongJun An" <sammiee5311@gmail.com>, jeff.hugo@oss.qualcomm.com,
	mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re:Re: bus: mhi: host: pci_generic: DW5930e does not come back from
 D3cold on a Latitude 9420
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <aywAGJrkVI_vtGcq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com>
 <axafv71RtE4Yt4Aq@debian> <20261213024124.3949740-1-sammiee5311@gmail.com>
 <aywAGJrkVI_vtGcq@debian>
X-NTES-SC: AL_Qu2SCviZvUAp5iaeYukckk4WhuY7WcOyuPkg2YZSc/MEpybhxw0GZnh4En3k8fK0LDqKjz6PThZI8s1jRoN/l5o3XClWzPs56BaaSlTjNA==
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
Message-ID: <4335362c.1572.1a2ba5a7744.Coremail.slark_xiao@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:eCgvCgDnj+EkwTFrWZqLAA--.23390W
X-CM-SenderInfo: xvod2y5b0lt0i6rwjhhfrp/xtbC6ASgBWsxwSR6dwAA37
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CgpBdCAyMDI2LTEyLTI0IDAxOjA5OjA2LCAiTWFuaXZhbm5hbiBTYWRoYXNpdmFtIiA8bWFuaUBr
ZXJuZWwub3JnPiB3cm90ZToKPk9uIFN1biwgRGVjIDEzLCAyMDI2IGF0IDExOjQxOjI0QU0gKzA5
MDAsIEh5ZW9uZ0p1biBBbiB3cm90ZToKPj4gSGkgTWFuaSwKPj4gCj4+IE9uIE1vbiwgRGVjIDA3
LCAyMDI2IGF0IDEyOjA3OjI3UE0gKzAwMDAsIE1hbml2YW5uYW4gU2FkaGFzaXZhbSB3cm90ZToK
Pj4gPiAyZjRkZGYyYmQxYmEgQUNQSTogc2NhbjogU3RvcCBjYWxsaW5nIGFjcGlfYnVzX2luaXRf
cG93ZXIoKSBlYXJseQo+PiA+IDU2MzZlZWJiN2JiMSBBQ1BJOiBQTTogRHJvcCBwYXJlbnQgc3Rh
dGUgdXBkYXRlIGZyb20gYWNwaV9kZXZpY2VfZ2V0X3Bvd2VyKCkKPj4gPgo+PiA+IFRyeSByZXZl
cnRpbmcgdGhlbSBzZXBhcmF0ZWx5IGFuZCBzZWUgaWYgaXQgaGVscHMuIElmIG5vdCwgdGhlbiBJ
J2Qgc3VnZ2VzdAo+PiA+IHJ1bm5pbmcgZ2l0IGJpc2VjdCB0byBmaW5kIHRoZSByZWFsIGN1bHBy
aXQuCj4+IAo+PiBUaGFua3MgZm9yIHRoZSBwb2ludGVycy4gSSB0cmllZCBib3RoIG9uIHY3LjQt
cmM2LiBSZXZlcnRpbmcKPj4gMmY0ZGRmMmJkMWJhICh0b2dldGhlciB3aXRoIGl0cyBmaXggYjkx
YWQzOWYyOWNlLCB3aGljaCBjb25mbGljdHMKPj4gb3RoZXJ3aXNlKSBvciA1NjM2ZWViYjdiYjEg
ZG9lcyBub3QgY2hhbmdlIGFueXRoaW5nLiBUaGUgZmlyc3QgcmVzdW1lCj4+IHN0aWxsIGZhaWxz
IHdpdGggLTIyLCBhbmQgdGhlIGxvb3AgcmVwZWF0cyBhYm91dCBldmVyeSA1OCBzZWNvbmRzLgo+
PiAKPj4gSSB0aGVuIGxvb2tlZCBmb3IgYSBnb29kIGtlcm5lbCB0byBzdGFydCBhIGJpc2VjdCBm
cm9tLCBhbmQgZm91bmQgbm9uZS4KPj4gTWFpbmxpbmUgNi4xLjE5MywgNi42LjE2NCBhbmQgNi4x
Mi4xMjEgZmFpbCB0b28uIE9uIHRoZXNlIGtlcm5lbHMgdGhlCj4+IGZpcnN0IHJlc3VtZSBmcm9t
IEQzY29sZCBhZnRlciBib290IHdvcmtzLCBhbmQgdGhlIHNlY29uZCBvbmUgZmFpbHMuCj4+IEl0
IHN0YXJ0cyB3aXRoIHRoZSBzYW1lICJVbmFibGUgdG8gY2hhbmdlIHBvd2VyIHN0YXRlIGZyb20g
RDNjb2xkIHRvCj4+IEQwLCBkZXZpY2UgaW5hY2Nlc3NpYmxlIiwgYW5kIGFib3V0IDIwIHNlY29u
ZHMgbGF0ZXI6Cj4+IApIaSwKSSBoYXZlIHRvIGNvbW1lbnQgaGVyZTogdGhpcyBpc3N1ZSBjb21l
cyBmcm9tIHRoZSBCSU9TIHNldHRpbmdzLgpXZSBnb3Qgc2FtZSBpc3N1ZSBvbiBEVzU5MzJlIGFu
ZCBEVzU5MzRlLgpUaGUgcm9vdCBjYXVzZSBpcyB0aGUgQklPUyBkaWRuJ3QgY29ycmVjdGx5IGhh
bmRsZSB0aGUgUEVXQUtFIHNpZ25hbApkdXJpbmcgdGhlIHdha2UgdXAuCgpDYW4gSSBmaW5kIG91
dCBpZiB0aGlzIG1vZGVsKExhdGl0dWRlIDk0MjApIGhhcyBvZmZpY2lhbGx5IHN0YXRlZCBzdXBw
b3J0CmZvciBMaW51eD8gQWxzbywgaXMgdGhpcyBwbGF0Zm9ybSBjdXJyZW50bHkgYXQgdGhlIGVu
ZCBvZiBpdHMgbGlmZSAoRU9MKT8KCklmIHllcywgeW91IGNhbiByZXF1ZXN0IERFTEwgdG8gZG8g
YSBCSU9TIHVwZGF0ZS4gT3IgeW91IGNhbiB0cnkgdG8gZGlzYWJsZQptMyBieSBhZGRpbmcgbm9f
bTMuCgpUaGFua3MKCj4+ICAgbWhpIG1oaTA6IERpZCBub3QgZW50ZXIgTTAgc3RhdGUsIE1ISSBz
dGF0ZTogTTMsIFBNIHN0YXRlOiBNMy0+TTAKPj4gICBtaGktcGNpLWdlbmVyaWMgMDAwMDphNTow
MC4wOiBmYWlsZWQgdG8gcmVzdW1lIGRldmljZTogLTUKPj4gCj4+IFRoZSByZWNvdmVyeSB0aGVu
IGJyaW5ncyB0aGUgbW9kZW0gYmFjaywgaXQgcnVudGltZSBzdXNwZW5kcyBhZ2FpbiwKPj4gYW5k
IHRoZSBmYWlsdXJlIHJlcGVhdHMgYWJvdXQgZXZlcnkgODAgc2Vjb25kcy4KPj4gCj4+IFRoZSA2
LjEga2VybmVsIHJ1bnMgd2l0aG91dCBETUEgcmVtYXBwaW5nIGFuZCBsb2dzIG5vIERNQVIgZmF1
bHRzLCBidXQKPj4gaXQgZmFpbHMgdGhlIHNhbWUgd2F5LiBTbyB0aGUgRE1BUiBmYXVsdHMgbG9v
ayBsaWtlIGEgcmVzdWx0IG9mIHRoZQo+PiBmYWlsdXJlLCBub3QgaXRzIGNhdXNlLgo+PiAKPj4g
U28gdGhpcyBkb2VzIG5vdCBsb29rIGxpa2UgYSByZWdyZXNzaW9uLiBJdCBsb29rcyBsaWtlIHRo
ZSBtb2RlbSBkb2VzCj4+IG5vdCBmdWxseSBjb21lIGJhY2sgZnJvbSBEM2NvbGQgb24gdGhpcyBt
YWNoaW5lLCBhcyB5b3Ugc2FpZC4gSSB3aWxsCj4+IHRha2UgaXQgdG8gdGhlIFBDSSBhbmQgQUNQ
SSBzaWRlIG5leHQsIHVubGVzcyB5b3Ugd291bGQgbGlrZSBtZSB0byB0cnkKPj4gc29tZXRoaW5n
IG9uIHRoZSBNSEkgc2lkZSBmaXJzdC4KPj4gCj4KPlNvcnJ5LCBNSEkgaXMgaG9wZWxlc3MgaGVy
ZS4KPgo+LSBNYW5pCj4KPi0tIAo+4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCu
vuCumuCuv+CuteCuruCvjQo=
