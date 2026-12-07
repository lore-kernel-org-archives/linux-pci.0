Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631702;
	b=OEQ8g892uD3lZjA11dWXZ2aXs3WJ8sOGvUKoZGQq/Gg+azoxd0s0tnb4nMRE3582rMG3
	 xT2WvZVzezdISN/vqrgrAttO6S/tEl+z7zheWg3QpPKhJgAcoDLmeX7fV7uel/DcGKRQK
	 ZhaCq1w2LIcgd+nkRdE8BzCQmI2xm24r3wLy35gJ6yHgL/kEWqgaB3SYu2iJy3XU1N+0t
	 b8zyz31/j1IgKtY0dknNYjvXdG9PLQZw8e3tONknF6nObLDD2rUC6MNOfFLt8py+M7hr5
	 TZa3ywHzN9l3RC459Y0VH0YGRKNU7LbUense4b4NkoXRZ8wBbJhGJTZStu+194qXT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631702;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 DKIM-Signature;
	bh=mKgF0H57vS7Qeao+phFiWv1v2ZekSngE4ULEYMhVBM4=;
	b=aPmkURnGm6WtQQxgr/Dpqj4rMhSJrFc/BTKuVrVrOPjTUtSDy9dY+iWTx2oEYQv27pC1
	 9WTXj/aEaQZXzlA06Bwjq2lddFxlvA9bZfcqtw4IS9gIVLA9uD5V89mIRhpTqzrnyUAPP
	 R0S8OnGsPnT6Sb6CPN4hZfPY9if0ri5fQ2UGR9Zj/w1ThOr5CoPi/WXmcVRlin51+uIl9
	 8clA8y8kY/+/Zx1J6JLzl+gkuQJWj/XNvkyQRhnOpCMunfg5TyZNIUBqci1xvubu1hKNI
	 ex4dyo3Rm/KbXo4olKFAGB6Lxcaacl79ZoEUokHRmA445YrgT1VnWxEcG1Omi+oR+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=h9Mfy1Qo;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 11136606A31D;
	Mon,  7 Dec 2026 08:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11136606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=h9Mfy1Qo
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: "Li,Rongqing" <lirongqing@baidu.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
CC: Len Brown <lenb@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: =?utf-8?B?562U5aSNOiBb5aSW6YOo6YKu5Lu2XSBSZTogW1BBVENIIHYzXSBQQ0kvQUNQ?=
 =?utf-8?B?STogSW5pdGlhbGl6ZSB0aGUgaGFuZGxlIGluIGFjcGlfZ2V0X3JjX3Jlc291?=
 =?utf-8?Q?rces()?=
Thread-Topic: =?utf-8?B?W+WklumDqOmCruS7tl0gUmU6IFtQQVRDSCB2M10gUENJL0FDUEk6IEluaXRp?=
 =?utf-8?B?YWxpemUgdGhlIGhhbmRsZSBpbiBhY3BpX2dldF9yY19yZXNvdXJjZXMoKQ==?=
Thread-Index: AQHddcMOTk7lO7tXWEaARIrk9PznQLc2cPIAgBrrTrA=
Date: Mon, 7 Dec 2026 08:21:27 +0000
Message-ID: <6918b12490b24f1c8977a457cf80b601@baidu.com>
References: <20261116120721.1713-1-lirongqing@baidu.com>
 <CAJZ5v0gWmUAhiCQDHaazOUh03BToZ=qtwGoEfqpct0O0Nv9t8w@mail.gmail.com>
In-Reply-To: <CAJZ5v0gWmUAhiCQDHaazOUh03BToZ=qtwGoEfqpct0O0Nv9t8w@mail.gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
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
	s=selector1; t=1796631690;
	bh=mKgF0H57vS7Qeao+phFiWv1v2ZekSngE4ULEYMhVBM4=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=h9Mfy1QoARf0VBUFaP83BSY0NNTeCTvTOQ4PuENYCUy9qP+eQum2wrBbLRqFkVbsB
	 k3WrzRyM6KJOtDy1Qiqn23LhPVHvbex4Ad2Tmi/1cvVdIvwL9EkXttEs9mlqg9LLMV
	 Da0hqZI+NNfrq0GwiE0QtkH4zCjdtImrZZY6/eMZiSbLIEii3V3kFGl65e2QTVkRUU
	 g1c/EpgquhUtOF2E7AQx0zdhHoTxqAhtxB1/0nU/RJPmLEs3ZlDvnF2txsetZWYMs9
	 bZn6SbOpyhzr8xiitx3Xpp9WhVBRWQArYC5ZrcEu0xwzWQ/VuqfVcvB2qqhRawHQ+M
	 L90azYCvtD64A==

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
Tk9ERVYgYXMgaW50ZW5kZWQuDQo+ID4NCj4gPiBGaXhlczogMTY5ZGU5NjljMDE4ICgiUENJL0FD
UEk6IFByb3ZpZGUgYWNwaV9nZXRfcmNfcmVzb3VyY2VzKCkgZm9yDQo+ID4gQVJNNjQgcGxhdGZv
cm0iKQ0KPiA+IFNpZ25lZC1vZmYtYnk6IExpIFJvbmdRaW5nIDxsaXJvbmdxaW5nQGJhaWR1LmNv
bT4NCj4gDQo+IEFja2VkLWJ5OiBSYWZhZWwgSi4gV3lzb2NraSAoSW50ZWwpIDxyYWZhZWxAa2Vy
bmVsLm9yZz4NCj4gDQoNClRoYW5rcw0KDQpBbmQgcGluZw0KDQpbTGksUm9uZ3FpbmddIA0KDQoN
Cj4gPiAtLS0NCj4gPiBEaWZmIHdpdGggdjI6IHJlbW92ZSBjaGVjayBpZiBoYW5kbGUgaXMgTlVM
TCBEaWZmIHdpdGggdjE6IGFkZCBmaXggdGFnDQo+ID4gZHJpdmVycy9wY2kvcGNpLWFjcGkuYyB8
IDIgKy0NCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
DQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wY2kvcGNpLWFjcGkuYyBiL2RyaXZlcnMv
cGNpL3BjaS1hY3BpLmMgaW5kZXgNCj4gPiBlMjYwMDg5Li5mMTRmNzRkIDEwMDY0NA0KPiA+IC0t
LSBhL2RyaXZlcnMvcGNpL3BjaS1hY3BpLmMNCj4gPiArKysgYi9kcml2ZXJzL3BjaS9wY2ktYWNw
aS5jDQo+ID4gQEAgLTgyLDcgKzgyLDcgQEAgaW50IGFjcGlfZ2V0X3JjX3Jlc291cmNlcyhzdHJ1
Y3QgZGV2aWNlICpkZXYsIGNvbnN0DQo+ID4gY2hhciAqaGlkLCB1MTYgc2VnbWVudCwgIHsNCj4g
PiAgICAgICAgIHN0cnVjdCBhY3BpX2RldmljZSAqYWRldjsNCj4gPiAgICAgICAgIGFjcGlfc3Rh
dHVzIHN0YXR1czsNCj4gPiAtICAgICAgIGFjcGlfaGFuZGxlIGhhbmRsZTsNCj4gPiArICAgICAg
IGFjcGlfaGFuZGxlIGhhbmRsZSA9IE5VTEw7DQo+ID4gICAgICAgICBpbnQgcmV0Ow0KPiA+DQo+
ID4gICAgICAgICBzdGF0dXMgPSBhY3BpX2dldF9kZXZpY2VzKGhpZCwgYWNwaV9tYXRjaF9yYywg
JnNlZ21lbnQsDQo+ID4gJmhhbmRsZSk7DQo+ID4gLS0NCj4gPiAyLjkuNA0KPiA+DQo+ID4NCg0K
