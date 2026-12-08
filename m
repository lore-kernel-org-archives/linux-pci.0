Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698661;
	b=OWOVAeUk+vjtpIDC0tg+61uevSikFAmDPVl8UO54c6Eq6ce0dbA4BLPbL2df5/KDyMLk
	 EhUaWdxogS5ZEJnpYI4VF0cM0fidqOkPvVx5Up/4X5fd+ZKBQWwBuVFbPClXxS2/d5c3g
	 svJ6GQM4b2XqrJZ+MKj6y88c8ZwyFcEw0mBlnG4/bMEMMwLXK2KyAJzuPAl962BBeTvmC
	 I+SaPeL+Cvyud3uQJZxw1v01CT+zlbRR+q4gtgvYWaBUmnbyiZMClVkS3G7haZ+IeDzs6
	 dJkJ7d4YfHgAyU+C0i9r5oRJkVdDD8EbQd2qIrPdA7+W9Iw5VOv9xDIQVSln9u7pn2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698661;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=elP1ZprLiK1XtZEmCp7Nk8E43vGVqGdRMm6KIKzqULI=;
	b=1tVRgibxtl7t5vuiGAq8YTPyJ6HGbW+7i31XCc9/X4mo5LorDVjnCdgVEFCtA98833oe
	 k+tuCg6VCaS2TAiO3ml1KSrLiVB/u4cGm735KinWAtrE9A2sftREc4OaF7+dvhcM1S/86
	 j+FREGDYx0yoa0fggij0I07LccoVWpEoZ5UEj1MVs3+e8qafndcnH884xJfkygCfwRjUW
	 MFRyNaQf8B+alDJOw+pksaI8A5PgG86/y7IZgVMx4s1HU13VYHI21M+VnCtGQfDUTseO3
	 0ShfZZOHV1/O90YnpguKqpasSok9+5oUYMAcb5XIsdiJ5MCcEL36vikEqbEGgONJHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=BHqW13qO;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 1FBA4606A31D;
	Tue,  8 Dec 2026 02:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=BHqW13qO
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.14
From: "Li,Rongqing" <lirongqing@baidu.com>
To: Bjorn Helgaas <helgaas@kernel.org>
CC: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: =?gb2312?B?tPC4tDogWz8/Pz9dIFJlOiBbUEFUQ0ggdjNdIFBDSS9BQ1BJOiBJbml0aWFs?=
 =?gb2312?B?aXplIHRoZSBoYW5kbGUgaW4gYWNwaV9nZXRfcmNfcmVzb3VyY2VzKCk=?=
Thread-Topic: [????] Re: [PATCH v3] PCI/ACPI: Initialize the handle in
 acpi_get_rc_resources()
Thread-Index: AQHddcMOTk7lO7tXWEaARIrk9PznQLdR65qAgACoRnA=
Date: Tue, 8 Dec 2026 02:57:32 +0000
Message-ID: <bdd81bf2c07443ed9850d578f1cbe7c0@baidu.com>
References: <20261116120721.1713-1-lirongqing@baidu.com>
 <20261208005403.GA1527560@bhelgaas>
In-Reply-To: <20261208005403.GA1527560@bhelgaas>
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
	s=selector1; t=1796698656;
	bh=elP1ZprLiK1XtZEmCp7Nk8E43vGVqGdRMm6KIKzqULI=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=BHqW13qOwniL9MTg9JwdavyyEUXL2UcrivmzZUfJK3i9fo47SBbgIaj8bcKBsYL5H
	 +rnFOs+DYct0Mol8tJYw41WnOcI2b/4VkxbXWNHGLXQMUc/3VOYzA9ilCWI3h27t4A
	 PA0t3BqnqhXEXEFsHZB/Fg1un1Sz2t75aXEaHulbUio/2LHEpzhe0O0pmq3+Ho5+QT
	 RfNjESS2Dm9bLqQ3weadt8OX7bAdwSeNu/A74yuuIdWg3TEEPvSJfe+TIb/kXJZcrp
	 or0NxhF7jVnoVmJn6fEAE10AYBJLwSo5iiNDV2/Sr+yaFanITNlYXZkh6TOBYzpKwL
	 iXuMJB5U3drpA==

DQo+ID4gYWNwaV9nZXRfZGV2aWNlcygpIHJldHVybnMgQUVfT0sgZXZlbiB3aGVuIHRoZSBuYW1l
c3BhY2Ugd2FsayBmaW5pc2hlcw0KPiA+IHdpdGhvdXQgYSBtYXRjaDsgaW4gdGhhdCBjYXNlIGl0
cyByZXR1cm5fdmFsdWUgYXJndW1lbnQgaXMgbm90DQo+ID4gd3JpdHRlbiwgYmVjYXVzZSBpdCBp
cyBvbmx5IHVwZGF0ZWQgd2hlbiBhIG1hdGNoIHRlcm1pbmF0ZXMgdGhlIHdhbGsNCj4gPiBlYXJs
eS4gIFRoZSBjYWxsZXIgcGFzc2VzIGFuIHVuaW5pdGlhbGl6ZWQgYWNwaV9oYW5kbGUsIHNvIG9u
IHRoZQ0KPiA+IG5vLW1hdGNoIHBhdGggYSBzdGFsZSBzdGFjayB2YWx1ZSBpcyBoYW5kZWQgdG8g
YWNwaV9mZXRjaF9hY3BpX2RldigpLA0KPiA+IHdoaWNoIHRyZWF0cyBpdCBhcyBhbiBBQ1BJIG5h
bWVzcGFjZSBub2RlOiBhY3BpX2dldF9kYXRhX2Z1bGwoKQ0KPiA+IHJlamVjdHMgYSBOVUxMIGhh
bmRsZSB1cCBmcm9udCwgYnV0IHRoZSBnYXJiYWdlIHZhbHVlIHBhc3NlcyB0aHJvdWdoDQo+ID4g
YW5kIGlzIGRlcmVmZXJlbmNlZCBpbiBhY3BpX25zX3ZhbGlkYXRlX2hhbmRsZSgpLCB3aGljaCBt
YXkgY3Jhc2ggb3IgeWllbGQgYQ0KPiBib2d1cyBhY3BpX2RldmljZS4NCj4gPg0KPiA+IEluaXRp
YWxpemUgdGhlIGhhbmRsZSB0byBOVUxMLiAgQSBtaXNzaW5nIG1hdGNoIHRoZW4gbWFrZXMNCj4g
PiBhY3BpX2ZldGNoX2FjcGlfZGV2KCkgcmV0dXJuIE5VTEwsIGFuZCB0aGUgZXhpc3RpbmcgTlVM
TCBjaGVjayBvbiB0aGUNCj4gPiByZXR1cm5lZCBhY3BpX2RldmljZSB0dXJucyBpdCBpbnRvIC1F
Tk9ERVYgYXMgaW50ZW5kZWQuDQo+IA0KPiBUaGFua3MuICBDYW4geW91IGRpc3RpbGwgdGhlIHN1
YmplY3QgbGluZSBhbmQgY29tbWl0IGxvZyBpbnRvIHNvbWV0aGluZyBtb3JlDQo+IG1lYW5pbmdm
dWw/ICBUaGlzIGlzIGJhc2ljYWxseSBsaW5lLWJ5LWxpbmUgZGVzY3JpcHRpb24gb2YgdGhlIGNv
ZGUsIGJ1dCBJJ2QgbGlrZSB0bw0KPiBjb25uZWN0IGl0IHRvIHRoZSBoaWdoZXItbGV2ZWwgaXNz
dWUuDQo+IA0KPiBJIHNlZSB0aGF0IHdlIGVuZCB1cCBkZXJlZmVyZW5jaW5nIGEgZ2FyYmFnZSBw
b2ludGVyLCBidXQgSSBkb24ndCB3aGF0IHNpdHVhdGlvbg0KPiBjYXVzZXMgdGhpcy4gIFNpbmNl
IHlvdSBtZW50aW9uIDE2OWRlOTY5YzAxOCwgSSBndWVzcyBpdCdzIGJlY2F1c2UNCj4gYWNwaV9n
ZXRfZGV2aWNlcygpIGxvb2tlZCBmb3IgYSBkZXZpY2UgKCJBTVpOMDAwMSIsICJISVNJMDA4MSIs
IG9yICJDQVZBMDJCIj8pDQo+IHdpdGggYSBfVUlEIHRoYXQgbWF0Y2hlcyB0aGUgX1NFRyB2YWx1
ZSBmcm9tIGEgUE5QMEEwMy9QTlAwQTA4IFBDSSBob3N0DQo+IGJyaWRnZSBhbmQgZGlkbid0IGZp
bmQgb25lPyAgU28gaXMgdGhpcyBhIHN5bXB0b20gb2YgYSBmaXJtd2FyZSBkZWZlY3Q/DQo+IE9i
dmlvdXNseSB3ZSBzaG91bGRuJ3QgY3Jhc2ggZXZlbiBpZiB0aGVyZSBpcyBhIGZpcm13YXJlIGRl
ZmVjdDsgSSBqdXN0IHdhbnQgYSBsaXR0bGUNCj4gYmFjayBzdG9yeSBoZXJlLg0KPiANClllcywg
dGhhdCdzIGV4YWN0bHkgdGhlIHRyaWdnZXIuICBUaGUgdGhyZWUgY2FsbGVycyBhc2sgZm9yDQoi
Q0FWQTAyQiIvIkhJU0kwMDgxIi8iQU1aTjAwMDEiIGFuZCBhY3BpX21hdGNoX3JjKCkgdGhlbiBj
b21wYXJlcyBfVUlEDQphZ2FpbnN0IHRoZSBzZWdtZW50IHRha2VuIGZyb20gdGhlIGhvc3QgYnJp
ZGdlIF9TRUcuICBJZiBmaXJtd2FyZQ0KZG9lc24ndCBwcm92aWRlIHRoYXQgZGV2aWNlIChvciBw
cm92aWRlcyBpdCB3aXRob3V0IGEgbWF0Y2hpbmcgX1VJRCksDQp0aGUgd2FsayBjb21wbGV0ZXMg
d2l0aG91dCBhIG1hdGNoOyBhY3BpX2dldF9kZXZpY2VzKCkgcmV0dXJucyBBRV9PSyBpbg0KdGhh
dCBjYXNlIGFuZCBsZWF2ZXMgaGFuZGxlIHVudG91Y2hlZC4NCg0KSXQgY2FuIGJlIGEgZmlybXdh
cmUgZGVmZWN0LCBidXQgYXQgbGVhc3QgdGhlIENhdml1bSBQRU0gZHJpdmVyIHRyZWF0cw0KIm5v
dCBmb3VuZCIgYXMgYSBzdXBwb3J0ZWQgb2xkLWZpcm13YXJlIGNvbmZpZ3VyYXRpb246DQp0aHVu
ZGVyX3BlbV9hY3BpX2luaXQoKSBmYWxscyBiYWNrIHRvIGNvbXB1dGluZyB0aGUgUEVNIHJlc291
cmNlcyBmcm9tDQp0aGUgc2VnbWVudCBudW1iZXIgd2hlbiB0aGUgbG9va3VwIGZhaWxzLCBhbmQg
dGhlIG90aGVyIHR3byBkcml2ZXJzDQpzaG91bGQganVzdCBmYWlsIHByb2JlLiAgV2l0aCB0aGUg
c3RhbGUgaGFuZGxlIHRoZXkgZGVyZWZlcmVuY2UgaXQgaW4NCmFjcGlfbnNfdmFsaWRhdGVfaGFu
ZGxlKCkgYW5kIGNyYXNoIGR1cmluZyBob3N0IGJyaWRnZSBlbnVtZXJhdGlvbg0KaW5zdGVhZC4N
Cg0KVGhlcmUgaXMgbm8gZmllbGQgcmVwb3J0OyB0aGlzIHdhcyBmb3VuZCBieSBpbnNwZWN0aW9u
IHdoaWxlIGxvb2tpbmcgYXQNCnRoZSBBRV9PSy1vbi1uby1tYXRjaCBiZWhhdmlvdXIsIGFuZCB0
aGUgUEVNIGZhbGxiYWNrIHNob3dzIHRoZSBuby1tYXRjaA0KcGF0aCBpcyByZWFjaGFibGUgd2l0
aCBleGlzdGluZyBmaXJtd2FyZS4gIEl0IHByb2JhYmx5IHN0YXllZCB1bm5vdGljZWQNCmJlY2F1
c2UgYSBsZWZ0b3ZlciB6ZXJvIGlzIHJlamVjdGVkIGJ5IGFjcGlfZ2V0X2RhdGFfZnVsbCgpIGFu
ZA0KemVyby1pbml0LXN0YWNrIGJ1aWxkcyBoaWRlIGl0IGNvbXBsZXRlbHk7IHdpdGggQ09ORklH
X0lOSVRfU1RBQ0tfTk9ORQ0KaXQgaXMgd2hhdGV2ZXIgdGhlIHByZXZpb3VzIHVzZXIgb2YgdGhh
dCBzdGFjayBzbG90IGxlZnQgdGhlcmUsIHdoaWNoDQpDT05GSUdfSU5JVF9TVEFDS19BTExfUEFU
VEVSTiB0dXJucyBpbnRvIGEgZGV0ZXJtaW5pc3RpYyBvb3BzLiAgVjQgd2lsbA0KcmV3cml0ZXMg
dGhlIHN1YmplY3QgYW5kIGNoYW5nZWxvZyB0byBkZXNjcmliZSB0aGUgcHJvYmxlbSBhbmQgdGhp
cw0KYmFjayBzdG9yeS4NCg0KdGhhbmtzDQoNCltMaSxSb25ncWluZ10gDQoNCg0K
