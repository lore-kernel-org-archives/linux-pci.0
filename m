Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631730;
	b=2vPyM1XEcvA0CzvAQjvb2EG/0Dp4oJ4PFCWX9bE8h7cTyQRRhOjv1AhJuUfN4+UY1kw9
	 HkEUVde9AQnAvMs3c90iRinT6xvCINVVJICSLgMVFjZdwuQy9cROJ6X7dp4mqyspvquW4
	 j2dTJrhVqkUy96REVHd5ZAjR0KyFwLLcfq4x5iiRZqjvRwSuCUfan51cX0viaNgZOZM1A
	 92F4eqgx4AwHi1HBlcMuAkD/176Rbz9N0hek0cGlxfR7Ibxu148pbnYU1TysXiEELy4yb
	 nyAs2JQK9e920bQ5yD8njzAqWDnNoYWZyO9bkakDvwrXWHUI4laDpIIDcatN0WjkXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631730;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=jeFdezv94WSDFZA8+LdHLa138eyfhfPE3y+aCNjuZx4=;
	b=JTOhx5dhvsi10Kef1K3GXXZMRlqTtxTeZi0j2Vu++f5oDBXurQRZgyMJ25OWFnz8pi4c
	 jDC0aEPJ1ccYOQUKZ8pw1C40L/gZwTVPgisyCq2PLNj9t6zwq5dLdlWkhDl/44Zw788QR
	 /+Ytggv+GK2/hDvBhUqvEm6SF1qjT3yfP5ww8JlquvUnF/7lhWAXgSO6y+naK48O8QzYK
	 o8ZtNgma4lYXJSC0HTmnvvlDp0AGt2dPewtfXIjGYWmHxTlxawsGVpRc7tyWz186NGSs1
	 OoDhlGQwzED3rFWWZbAugo+eU/1T8u293dxgc/prY+ShsOfCPgxVq6/035Ekliv/8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fZBY1NCO;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 78992606A33F;
	Mon,  7 Dec 2026 08:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78992606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fZBY1NCO
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.48
From: "Li,Rongqing" <lirongqing@baidu.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Philipp Stanner
	<pstanner@redhat.com>, =?gb2312?B?S3J6eXN6dG9mIFdpbGN6eai9c2tp?=
	<kwilczynski@kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: =?gb2312?B?tPC4tDogW1BBVENIIHYyXSBQQ0k6IEZpeCBwY2ltX2lvbWFwX3JlZ2lvbnMo?=
 =?gb2312?Q?)_error_path_rollback_and_leak?=
Thread-Topic: [PATCH v2] PCI: Fix pcim_iomap_regions() error path rollback and
 leak
Thread-Index: AQHddySYY2/uZ/oEXkqhh7+eEc/e4LdRWaXQ
Date: Mon, 7 Dec 2026 08:22:04 +0000
Message-ID: <27c4c4d50f9340a0a1a73336f28f7ae3@baidu.com>
References: <20261118061809.2327-1-lirongqing@baidu.com>
In-Reply-To: <20261118061809.2327-1-lirongqing@baidu.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796631728;
	bh=jeFdezv94WSDFZA8+LdHLa138eyfhfPE3y+aCNjuZx4=;
	h=From:To:Subject:Date:Message-ID:Content-Type;
	b=fZBY1NCOVbYso4gkKhlWHp+tFDGWUw1CruZJ+CJyPUe59Wzu+ww0NkduQP+tG9I1R
	 Gx+q25YSJb0Q//CaG6tzFW+5h4U6Df7Q2eqHmfa125V6BwxJ8t7aWYpeMPC7msEBdf
	 GWA4jftMvVxHoVCT1+3HKZHLSTUPcRYYJ/e0wY0IdA4LUkdy0nFLsmYBywC/xSy2hr
	 sXFqMmAbu5hniQsJ0pdwVfz+gNM+77mvSqu1jt47X7WWRwFDiKVu73BKEdj+dsU5Ko
	 oVI3NFyPBddhOShjc7OwNQrzyCAi3/bHLx1Vo9D8m4EYCzoXsK3fdDoJB/QIq5t5v4
	 nxYN/EUpe8Btg==

DQoNCj4gRnJvbTogTGkgUm9uZ1FpbmcgPGxpcm9uZ3FpbmdAYmFpZHUuY29tPg0KPiANCj4gcGNp
bV9pb21hcF9yZWdpb25zKCkgaGFzIHR3byBwcm9ibGVtcyBpbiBpdHMgZXJyb3IgcGF0aC4NCj4g
DQo+IEZpcnN0LCB0aGUgcm9sbGJhY2sgbG9vcCB3YWxrcyBldmVyeSBCQVIgaW5kZXggYmVsb3cg
dGhlIGZhaWxpbmcgb25lIGFuZCB1bm1hcHMNCj4gaXQsIHJlZ2FyZGxlc3Mgb2Ygd2hldGhlciB0
aGF0IEJBUiBpcyBpbiB0aGUgbWFzayB0aGlzIGNhbGwgd2FzIGFza2VkIHRvIG1hcC4NCj4gcGNp
bV9pb3VubWFwX3JlZ2lvbigpIG1hdGNoZXMgZGV2cmVzIGVudHJpZXMgYnkgKHR5cGUsIGJhcikg
b25seSwgc28gaXQgY2FuDQo+IHJlbGVhc2UgYSBtYXBwaW5nIHRoYXQgYW4gZWFybGllcg0KPiBw
Y2ltX2lvbWFwX3JlZ2lvbigpL3BjaW1faW9tYXBfcmVnaW9ucygpIGNhbGwgbWFkZS4gVGhlIGRy
aXZlciBpcyB0aGVuIGxlZnQNCj4gd2l0aCBhbiBfX2lvbWVtIHBvaW50ZXIgdGhhdCBoYXMgYmVl
biB1bm1hcHBlZCBhbmQgYSBsZWdhY3kgdGFibGUgZW50cnkNCj4gY2xlYXJlZC4gUmVzdHJpY3Qg
dGhlIHJvbGxiYWNrIHRvIGJhcnMgaW4gbWFzay4NCj4gDQo+IFNlY29uZCwgd2hlbiBwY2ltX2Fk
ZF9tYXBwaW5nX3RvX2xlZ2FjeV90YWJsZSgpIGZhaWxzLCB0aGUgY3VycmVudCBiYXIncw0KPiBt
YXBwaW5nIGlzIG5vdCByZWxlYXNlZDogdGhlIHJvbGxiYWNrIGxvb3Agc3RhcnRzIGF0IC0tYmFy
LCBzbyB0aGUgZmFpbGluZyBCQVIgaXRzZWxmDQo+IGlzIHNraXBwZWQsIGFuZCB0aGUgbWFwcGlu
ZyBzdGF5cyByZWdpc3RlcmVkIHVudGlsIHRoZSBkcml2ZXIgZGV0YWNoZXMuIFJlbGVhc2UgaXQN
Cj4gb24gdGhpcyBwYXRoIGFzIHdlbGwuDQo+IA0KPiBGaXhlczogYmJhZmY2OGJmNGE0ICgiUENJ
OiBBZGQgbWFuYWdlZCBwYXJ0aWFsLUJBUiByZXF1ZXN0IGFuZCBtYXANCj4gaW5mcmFzdHJ1Y3R1
cmUiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBMaSBSb25nUWluZyA8bGlyb25ncWluZ0BiYWlkdS5jb20+
DQoNClBpbmcsIHRoYW5rcw0KDQpbTGksUm9uZ3FpbmddIA0KDQo+IC0tLQ0KPiBEaWZmIHdpdGgg
djE6IHMvYmFyL0JBUi8NCj4gDQo+ICBkcml2ZXJzL3BjaS9kZXZyZXMuYyB8IDYgKysrKystDQo+
ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9wY2kvZGV2cmVzLmMgYi9kcml2ZXJzL3BjaS9kZXZyZXMuYyBp
bmRleCBmMDc1ZTc4Li45YmRiNGRlDQo+IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3BjaS9kZXZy
ZXMuYw0KPiArKysgYi9kcml2ZXJzL3BjaS9kZXZyZXMuYw0KPiBAQCAtNjg5LDE0ICs2ODksMTgg
QEAgaW50IHBjaW1faW9tYXBfcmVnaW9ucyhzdHJ1Y3QgcGNpX2RldiAqcGRldiwgaW50DQo+IG1h
c2ssIGNvbnN0IGNoYXIgKm5hbWUpDQo+ICAJCQlnb3RvIGVycjsNCj4gIAkJfQ0KPiAgCQlyZXQg
PSBwY2ltX2FkZF9tYXBwaW5nX3RvX2xlZ2FjeV90YWJsZShwZGV2LCBtYXBwaW5nLCBiYXIpOw0K
PiAtCQlpZiAocmV0ICE9IDApDQo+ICsJCWlmIChyZXQgIT0gMCkgew0KPiArCQkJcGNpbV9pb3Vu
bWFwX3JlZ2lvbihwZGV2LCBiYXIpOw0KPiAgCQkJZ290byBlcnI7DQo+ICsJCX0NCj4gIAl9DQo+
IA0KPiAgCXJldHVybiAwOw0KPiANCj4gIGVycjoNCj4gIAl3aGlsZSAoLS1iYXIgPj0gMCkgew0K
PiArCQlpZiAoIW1hc2tfY29udGFpbnNfYmFyKG1hc2ssIGJhcikpDQo+ICsJCQljb250aW51ZTsN
Cj4gIAkJcGNpbV9pb3VubWFwX3JlZ2lvbihwZGV2LCBiYXIpOw0KPiAgCQlwY2ltX3JlbW92ZV9i
YXJfZnJvbV9sZWdhY3lfdGFibGUocGRldiwgYmFyKTsNCj4gIAl9DQo+IC0tDQo+IDIuOS40DQoN
Cg==
