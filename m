Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.111.35.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881525;
	b=XKgD2/1LniMESKfKgSFIxZLjF2MAqm5HSSFn4vqVh68axpQT7j2OzLVr9z1aFim/mgpi
	 +0rfnrM4W/51WGjgYr5Mr2Ff82WZt1Eib2wGGDYTMWsrQYlmY7yheL5wG5rHKu/9D0TrM
	 yXuXidmdMa6CG3MvKykwIPB/d2zBp19Wy3oTaU6nHNfQ45NWPu+PjNAYvgHhR0WOaffRP
	 l+9Uc5YBBPKm8hIJQEOFGfrPq+RXjd6BL1XaOx72HhuQFuDqLOedEpVj3ZwIr0ZrqHa1e
	 qmm/hxtJA6lp2JBmCJkb7Lfj52iBtJF/5dEkvgwHby5T5+KRLx3cnjqdwT9rPEzsMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881525;
	h=DMARC-Filter:X-Originating-IP:X-Works-Smtp-Source:Received:
	 DKIM-Signature:X-Session-ID:MIME-Version:Message-ID:Date:From:
	 Importance:To:Cc:Subject:X-Originating-IP:X-Works-Send-Opt:
	 Content-Type:Content-Transfer-Encoding;
	bh=42ySdEnIDlWGqMEbRA+yr0LyQBR4gB4fsj4KEWWAHzw=;
	b=grEN3YQF4klz+W6Bybu2aHw11yiy4uzrAkFyHji2/7KVXPMoZhQkTRacyB//pd7X+6Km
	 NmL1aivXqFGIt+MCLKN+NLpMHNSKCZBLg5uFzhu9lKIm9gFRtNZDakFwT1O59+TAOCvCI
	 VyX33QermsuPvKYj71PriPxhBs0+zd0Vb9zMvAaVapX7bLaqgmQRmPsvg3FP4J4vg2eTe
	 GO0RhN10tmzVqSpiAQPIetvEP4o79Mqjb8nSaLky3jLROpUKIZk2YOSYn1/RMVatM6dFt
	 hgt10OHZBKOX5T/G9AYHSgniBT60ficxxfN5NAM0NANBluSqCRCP1Eazs6ThdqlyZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=naver.com;
	spf=pass smtp.mailfrom=naver.com;
	dkim=pass header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=GOpu7BGz;
	arc=none smtp.remote-ip=114.111.35.156
Received: from cvsmtppost11.nm.naver.com (cvsmtppost11.nm.naver.com [114.111.35.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE18606A683
	for <linux-pci@vger.kernel.org>; Sat,  2 Jan 2027 09:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE18606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=naver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=GOpu7BGz
X-Works-Smtp-Source: i9K/aA2lFqJCpNmrKxEwWHF0
Received: from nv1s-hmac-real-2 ([10.180.31.91])
  by cvsmtppost11.nm.naver.com with ESMTP id jHwRCHgCSKqloF5GIPt6iw
  for <multiple recipients>;
  Sat, 02 Jan 2027 09:18:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208;
	t=1798881516; bh=42ySdEnIDlWGqMEbRA+yr0LyQBR4gB4fsj4KEWWAHzw=;
	h=Message-ID:Date:From:To:Subject:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GOpu7BGzvvwhLdpZ+EbkSo1rjz7n3fP2GJEnHXYjPG/cL0IywBGz6CsJj6qyAS00J
	 g4Wo0Yo7JeszLBgJz+K+G9Rq1zzyRs+za+R5XyfHhNODAbM1tS9F9q4DjfukkKrgED
	 O5PwDt+5h4IRVHVYGjSFZIIJadh0ZKQiG8dGsbg+q70ywkqK2FvUVVVGgCiHOxRIYR
	 pCo/EA3rncNf9c3C/o1azurFA2uNiNW5pMcafI0Ch+UsTb0gUGXdnAsOseFiLVCktY
	 EIyJVsueQkUlZjBXtUjXGa0VoWZ4bZ40m5tcBoQbC0NsahkPUqsRcTKiAcTrxaggDX
	 SRpXuzlBFlujw==
X-Session-ID: d4b853b174c42d4c395aff49164500ff2c40d7611689a39049c847ec4a40f338
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <1fe5456d549cbbd476944f45c9f363e7@cweb013.nm>
Date: Sat, 02 Jan 2027 18:18:35 +0900
From: =?utf-8?B?7Jyk7J287Y+J?= <dlfvud777@naver.com>
Importance: normal
To: <kaloz@kernel.org>
Cc: <bhelgaas@google.com>,
	<linux-pci@vger.kernel.org>
Subject: =?utf-8?B?UmU6IFtQQVRDSF0gUENJOiBSdW50aW1lLXJlc3VtZSB0aGUgYnJpZGdlIHdoaWxlIHJlcw==?=
	=?utf-8?B?Y2FubmluZyBhIGJ1cw==?=
X-Works-Send-Opt: vw+rp4wvjHmmjAbXFr39jAFYKxurFAgmFoglKXwtxBmwjAg=
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64

SGkgSW1yZSBhbmQgUENJIG1haW50YWluZXJzLAoKSSBhbSBmb2xsb3dpbmcgdXAgb24gdGhlIERl
YyAxNCBwYXRjaDoKaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcGNpLzIwMjYxMjE0MDkz
NTQxLjI4MDAtMS1rYWxvekBrZXJuZWwub3JnLwoKSSB0ZXN0ZWQgdGhlIHBvc3RlZCBjaGFuZ2Ug
b24gYSByZWxhdGVkIHBhdGguIFdoZW4gdGhlIGxhc3QgZW5kcG9pbnQKaGFzIGJlZW4gcmVtb3Zl
ZCBmcm9tIGEgbm9uLXJvb3QgYnVzLCB3cml0aW5nIHRoYXQgYnVzJ3MgcmVzY2FuCmF0dHJpYnV0
ZSBjYWxscyBwY2lfcmVzY2FuX2J1c19icmlkZ2VfcmVzaXplKCkgZGlyZWN0bHkuIEl0IGRvZXMg
bm90CmVudGVyIHBjaV9yZXNjYW5fYnVzKCksIHNvIHRoZSBuZXcgUE0gcmVmZXJlbmNlIGRvZXMg
bm90IGNvdmVyIHRoaXMKY2FzZS4gVGhlIGhvc3QgYnJpZGdlIGl0c2VsZiByZW1haW5lZCBwcmVz
ZW50IHRocm91Z2hvdXQgbXkgdGVzdC4KCk9uIHg4NiBJIHVzZWQgYW4gSW50ZWwgODA4NjphNzBk
IFJvb3QgUG9ydCBhbmQgYW4gdW5ib3VuZCBGUEdBIGVuZHBvaW50CigxMGVlOjcwMjIpIGFzIGl0
cyBvbmx5IGNoaWxkLiBJIGNvbXBhcmVkIHR3byBzZXBhcmF0ZWx5IGJvb3RlZCBidWlsZHMKb2Yg
NDI4MmNhODkzMWJiODE5OWY1NjliYjJiYjQ2NzUyYjIyYjZiMzFmNC4gSSByZXRhaW5lZCB0aGUg
TVBTCmNvbmZpZ3VyYXRpb24gY2FsbCBpbiB0aGlzIHRyZWUgd2hlbiBhZGFwdGluZyB0aGUgaHVu
ayBjb250ZXh0LgpBbGwgbmluZSBhZGRpdGlvbnMgZnJvbSB5b3VyIERlYyAxNCBwYXRjaCB3ZXJl
IHVuY2hhbmdlZC4KCkZvciBlYWNoIHJ1biBJIGRpc2FibGVkIEQzY29sZCBvbiB0aGUgcG9ydCwg
c2V0IGl0cyBhdXRvc3VzcGVuZCBkZWxheQp0byAxMDAgbXMsIGFsbG93ZWQgcnVudGltZSBQTSBh
bmQgcmVtb3ZlZCBvbmx5IHRoZSBlbmRwb2ludC4gQWZ0ZXIKYWJvdXQgMi4yIHMgSSB2ZXJpZmll
ZCBEM2hvdCwgcnVudGltZSBzdXNwZW5kZWQgYW5kIHplcm8gYWN0aXZlIGNoaWxkcmVuLgpJIHRo
ZW4gd3JvdGUgMSBvbmNlIHRvIHRoZSBzdWJvcmRpbmF0ZSBidXMncyByZXNjYW4gYXR0cmlidXRl
OgoKICAvc3lzL2J1cy9wY2kvZGV2aWNlcy8wMDAwOjAwOjAxLjAvcGNpX2J1cy8wMDAwOjAxL3Jl
c2NhbgoKICBDaGFuZ2UgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBFUCBmb3VuZCAgIFBv
cnQgYWZ0ZXIgZmlyc3Qgc2NhbgogIFBvc3RlZCBjaGFuZ2Ugb25seSAgICAgICAgICAgICAgICAg
IG5vICAgICAgICAgRDAgLyBzdXNwZW5kZWQKICBTYW1lICsgZ3VhcmQgb24gZW1wdHktYnVzIGJy
YW5jaCAgICB5ZXMgICAgICAgIEQwIC8gYWN0aXZlCgpBZnRlciB0aGUgZmlyc3QgbWlzcyBJIHJl
c3VtZWQgdGhlIHBvcnQgYmVmb3JlIGEgcmVjb3ZlcnkgcmVzY2FuLgpUaGF0IHJlY292ZXJlZCB0
aGUgZW5kcG9pbnQuIEluIHRoZSBndWFyZGVkIGJ1aWxkIGl0IHdhcyBhbHJlYWR5CnByZXNlbnQg
d2l0aCBhbiBhY3RpdmUgY2hpbGQgY291bnQgb2Ygb25lIGJlZm9yZSBhbnkgcmVjb3Zlcnkgc3Rl
cC4KCkkgdXNlZCBQTV9SVU5USU1FX0FDUVVJUkUoJmJ1cy0+c2VsZi0+ZGV2LCBwbSkgaW4gdGhl
IGVtcHR5IG5vbi1yb290CmJyYW5jaCBvZiBidXNfcmVzY2FuX3N0b3JlKCksIGNoZWNrZWQgUE1f
UlVOVElNRV9BQ1FVSVJFX0VSUigmcG0pCmFuZCBrZXB0IHRoZSByZWZlcmVuY2UgdGhyb3VnaCBi
cmlkZ2UgcmVzb3VyY2UgYXNzaWdubWVudCBhbmQgZGV2aWNlCnJlZ2lzdHJhdGlvbi4gVGhlIGd1
YXJkIGlzIHNjb3BlZCBpbnNpZGUgdGhlIHJlc2Nhbi9yZW1vdmUgbG9jay4KSWYgdGhlIGd1YXJk
IHJlcG9ydHMgYW4gZXJyb3IsIG15IHRlc3QgY2hhbmdlIHJldHVybnMgaXQgdG8gdGhlCnN5c2Zz
IHdyaXRlciB3aXRob3V0IHNjYW5uaW5nLiBZb3VyIHBhdGNoIGNvbnRpbnVlcyBzY2FubmluZyBv
biBhCnJlc3VtZSBlcnJvci4gSSBkaWQgbm90IGNvbXBhcmUgdGhvc2UgZXJyb3IgcGF0aHMuCgpP
bmUgZmlyc3Qgc2NhbiBwZXIgaW1hZ2Ugb24gdGhpcyB0b3BvbG9neSBpcyBhbGwgSSB0ZXN0ZWQg
aW4gdGhpcwpjb21wYXJpc29uLiBUaGUgdHdvIGJ1aWxkcyBoYXZlIG5vIGN1c3RvbSB0cmFjaW5n
LiBJbiBhIHNlcGFyYXRlCmluc3RydW1lbnRlZCBydW4sIHRoZSBlbXB0eSBicmFuY2ggcmVhZCAw
eGZmZmZmZmZmIGJlZm9yZSByZXN1bWUKYW5kIDB4NzAyMjEwZWUgYWZ0ZXIgcmVzdW1pbmcgYWhl
YWQgb2YgdGhlIHNjYW4uIEkgZGlkIG5vdCBjYXB0dXJlCm9uLXdpcmUgVExQcywgaW5qZWN0IHJl
c3VtZSBmYWlsdXJlcyBvciBleGVyY2lzZSBhIFBNLWRpc2FibGVkCmJyaWRnZS4gSSBoYXZlIG5v
dCB0ZXN0ZWQgdGhlIG9yaWdpbmFsIGhvc3QtYnJpZGdlIHJlcHJvZHVjZXIuCgpXb3VsZCB5b3Ug
cHJlZmVyIGhhbmRsaW5nIHRoZSBlbXB0eS1idXMgcGF0aCBhdCB0aGUgc3lzZnMgY2FsbCBzaXRl
Cm9yIG1vdmluZyB0aGUgUE0gaGFuZGxpbmcgaW50byBhIGhlbHBlciBzaGFyZWQgYnkgYm90aCBz
Y2FuIHBhdGhzPwoKSSB1c2VkIE9wZW5BSSBDb2RleCB0byBjb21wYXJlIHRoZSBjb2RlIHBhdGhz
LCBwcmVwYXJlIHRoZSBjYW5kaWRhdGUKYW5kIHRlc3Qgc2NyaXB0cywgcnVuIHRoZSBib2FyZCB0
ZXN0cywgY2hlY2sgbG9ncyBhbmQgZHJhZnQgdGhpcyBub3RlLgoKQmVzdCByZWdhcmRzLApZb29u
IElsIFB5dW5nCmRsZnZ1ZDc3N0BuYXZlci5jb20KaHR0cHM6Ly9naXRodWIuY29tL3lvb25pcA==
