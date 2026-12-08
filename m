Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766282;
	b=ATz/W+UrJdG/HHc9Xjv/mgLv860C6fMCXxZB/U3Kccm70ynfGb3Fw417Vt8Dl7e+w2S9
	 UYi4lJ4po4lX6tFnp8rGSHehkcRx6/cfLUmAF+Qd8igk9Hv+Q/+ydYU7CQO7K4JRpEbxK
	 1AjQ6hRiFxsThnjBZW14BdYJrL1pKRewBjscD6AFt0GNAzG4Bx6k13Ml4mXeVQTUjpC3L
	 fF9j6hIQ2Sb1jjydABkKSt25eS8rZni/1JYwGNGgcFCPJaNPvMdQ0YT9zFZGo1ANh29w2
	 jwPH4WE4qy1WG+O3Lde4SYNJ2USjmq4Xr45PzYrQKxTFPcRu7uBBlyBK0Ny5BSp+xDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=A2Av5itgUc97hsmE9Bi0qxzpo9X8hzNorX2uqdwgEB0=;
	b=yjY0OpvPavYcPL3phWg7gY764F4/tKJRSin29XuMNdMys2y+JHFFKtyDBB24kFIO/sZy
	 ZrM6iB0SxtzLYD1x5W3DkYkK6t/8VgycxVbFTdGHoyK+IK7N3YH0NBgkEbfZw+eEzGj2w
	 oQPWWQeUsEDjG7WFiMwSWHE9v8lFxqvKyqKR2493SQlS6aFKghYeExbGNimTGeNOHUKxi
	 kxRD/Da1vcnclR8j3zr3EZS+wbO0HoHoR4a6JbZ0QoZAKLMlldFIyURG88EGnacJ3K0bZ
	 OhIu1HCgPIZYUzpnnwnZqyc/M/Z37ME2YwPtSHs9kKlktWmA5za6Erf0fUsLTftz33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7DupED1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A6B606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 21:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7DupED1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so247646f8f.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 13:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796766281; x=1797371081; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A2Av5itgUc97hsmE9Bi0qxzpo9X8hzNorX2uqdwgEB0=;
        b=M7DupED1mHsGSZCc56Q0QkGdKA8VJbg7Y3S18F78yzMj9rMsXqFU0hdQxBorjiuZ9y
         OI0kHE2sZR7tDJl/GX1lOB7rH0F+m6gZgcy5yHc8hwalkfu+hlWNVlIjNkxgdHyrRE9z
         vgAk/ug4ibnJCJCZ1za5fMPBc+lRyotDAJoZZgvKyv0Ik3gyfrn6ttu5kHDEdfP0WiVz
         psmWA7qEISOMUEO3Y2Ixpk+sGgl2gLLHBbRcXJPrwArT8fdleZsM33sbxAj/xwMBsTRd
         jpx4FsUZtfnp8e4g6433vRIi8Fs4AUNjaiMdWTugxgW3txbebyUlK3vR4lW4y8z0qvUt
         qdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766281; x=1797371081;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2Av5itgUc97hsmE9Bi0qxzpo9X8hzNorX2uqdwgEB0=;
        b=dL04xx6spbsnoPzY7iV2WEApq3T4cLgUhkh0kbdHcVtYn9G7e+5dv30Uu6Y2eXUtaB
         nxOsdxIyoFdG/dAsK6v9gaGI+0UnMS+iths56i0+9wLc0pIl/YzugC4M1HBbz8N6ku6J
         XTtc4tUTnoazyrwuRP3O/8U/d2RlsGzifWtgh9zJnMKRVkqE9fiolkgv0GVeO9UxENaA
         EHA8DZdsZrHhKld9vHcb52Cw0UyPte1nAH0M1A+Dk/AryBK3OF3j2g55B4CAI+r9GES/
         blxADNIUBejbkvXpE8fzCvYQd4KRmufWRt0Xn6YwHpm1apQXIBFmWXrmnhAW6/Cj7jsX
         KLMg==
X-Forwarded-Encrypted: i=1; AL+hErEdteVI/0D20B+jeVym1HIdBZzcO8nTyA4K12v6H44m/Zt3muGHphCVn/zZKtJLggUjxrRnS82/mbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa6LaRuygtaz1CcTTfo8O+ynbMK0ZV834W0c4DR1OGzV2E3i5n
	OonezfR/97ACPxfMSRgrYDJdr+82au2cgoz5+NRGX7CbQSOQF6lyBl2/
X-Gm-Gg: AZFdTZeMK6vlxGCRcPHwZ0U+ZMD8T1D+KLyESrqrz4usABa7fb+2Ojj6lCzvMyipbiT
	GEA2RvqlOiCS7VjVQIPmx1mTvcnqBmF5vTDH9HDKusCQidm3eCp5Cjp89XIf13jgsaAbL1wjUjM
	nMf3eEGckLlO/aFKcjTjCCQBNd+ct7L7Tv4Ie5HVlty8U/WwLE1A3Aa6hLiqNIWCrS+lZy3wpID
	y4jFiJ6MEMFaBMa7SHjiCnEkXHqGIbpeeN3bng0AeBvXS/bjzVgnbD5w+S9+8QW+ol3GnlcDE3j
	kJ2Isgq4FEHnhQae325x+uXYyIZ43RD2KsXIfjSttJX3ElqRCOegraS/XE8w6k2QfUar/LOD1zk
	qayilk+BmlbundBforAsDKm9qqLD37QPmjlTaYSSzQ3/5JpqSbAj4fRdqQuyZIkDi+woVvNMNM+
	TZbQ5O5OyRXHzsAcmM7j2JNseHCz2Wz2/j9aTA2sc0Z99AnbDFTdgJMAMS09gQh0BJGE8gRBVCe
	9LkKfc6NHZ09b6cyVgO1Ik6nXzCGx6/AUazeEoGXm49Bqy1NGdj1DY9Ko05Z/y7iWms3fLiw4vt
	pEFGih/psYTcHFjocyIWgnrDGt7QXWlWiCxUOyQbLTMG4nNCecbVt+fZMFMYsKnyoL1jy8AK8Xx
	8kp1l8TSs
X-Received: by 2002:a05:6000:40c8:b0:4a4:14db:2348 with SMTP id ffacd0b85a97d-4e046ad66ecmr1311360f8f.35.1796766280455;
        Tue, 08 Dec 2026 13:44:40 -0800 (PST)
Received: from ?IPV6:2001:818:dc1d:c500:21cd:8ec9:48da:59ee? ([2001:818:dc1d:c500:21cd:8ec9:48da:59ee])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029c80c7csm1518310f8f.50.2026.12.08.13.44.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:44:39 -0800 (PST)
Message-ID: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
Date: Tue, 8 Dec 2026 21:44:37 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is
 wired
To: MuXian Chen <a18165943161@gmail.com>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Mario Limonciello <superm1@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, David Glushkov <david.glushkov@sntiq.com>,
 linux-pci@vger.kernel.org
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
Content-Language: en-US
From: Diogo Sousa <diogogsousa@gmail.com>
Autocrypt: addr=diogogsousa@gmail.com; keydata=
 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
 hq9XZVX1eRVA
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------lyCgxBdWHGbg06m6zSqkEtJR"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------lyCgxBdWHGbg06m6zSqkEtJR
Content-Type: multipart/mixed; boundary="------------wPQmGz5lm4UUbkR0kEqWMHgL";
 protected-headers="v1"; hp="clear"
Message-ID: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
Date: Tue, 8 Dec 2026 21:44:37 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is
 wired
To: MuXian Chen <a18165943161@gmail.com>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Mario Limonciello <superm1@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, David Glushkov <david.glushkov@sntiq.com>,
 linux-pci@vger.kernel.org
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
Content-Language: en-US
From: Diogo Sousa <diogogsousa@gmail.com>
Autocrypt: addr=diogogsousa@gmail.com; keydata=
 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
 hq9XZVX1eRVA
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>

--------------wPQmGz5lm4UUbkR0kEqWMHgL
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMTA6MDI6MTRQTSAtMDgwMCwgTXVYaWFuIENoZW4g
d3JvdGU6DQogPiBCaW5kaW5nIHRoZSBmdW5jdGlvbiBvbiBzdWNoIGEgYm9hcmQgaGFzIG5v
IHVwc2lkZSBhbmQgYSByZWFsIGNvc3Q6IHRoZQ0KID4gcHJvYmUgcGF0aCBydW5zIGFjcDZ4
X2luaXQoKSBhbmQgdGhlIHJ1bnRpbWUgc3VzcGVuZCBwYXRoIHRoZW4gZ2F0ZXMgdGhlDQog
PiBhdWRpbyBjbG9jayAoQUNQX0NMS01VWF9TRUwgPSAwKSBpbiBhY3A2eF9kZWluaXQoKS7C
oCBUaGUgYmxvY2sgc2hhcmVzDQogPiB0aGF0IGNsb2NrIGRvbWFpbiB3aXRoIHRoZSBIREEg
Y29udHJvbGxlciBvbiB0aGUgc2FtZSBQQ0kgc2VnbWVudCwgYW5kDQogPiBIREEgY2FuIGVu
ZCB1cCB3aXRoDQogPg0KID7CoCDCoHNuZF9oZGFfaW50ZWwgMDAwMDowNjowMC42OiBDT1JC
IHJlc2V0IHRpbWVvdXQjMiwgQ09SQlJQID0gNjU1MzUNCiA+DQogPiBzb21ldGltZXMgd2l0
aG91dCByZWNvdmVyaW5nLg0KDQpIaSBNdVhpYW4sDQoNCkkndmUgYmVlbiBjaGFzaW5nIHRo
ZSBzYW1lIHJlZ3Jlc3Npb24gb24gYW4gQVNVUyBST0cgU3RyaXggRzE2IEc2MTRGUiwNCmFu
ZCBwb3N0ZWQgYSBQQ0kgcXVpcmsgZm9yIGl0IGluIE9jdG9iZXI6DQoNCmh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAxNjEzNTA0Mi40NDkxNC0xLWRpb2dvZ3NvdXNhQGdt
YWlsLmNvbS8NCg0KSSB0aGluayB0aGUgdHJpZ2dlciBpcyBhIHJhY2UgYmV0d2VlbiB0aGUg
X1BTMCBtZXRob2RzIG9mIHRoZSBBQ1AgYW5kDQpIREEgZnVuY3Rpb25zLCBub3QgdGhlIGNs
b2NrIGdhdGluZy4gSW4gQU1EJ3MgQ1BNQUNQVjQgU1NEVCwgZWFjaCBfUFMwDQpzZXRzIGl0
cyBmdW5jdGlvbidzICJwcmVzZW50IiBmbGFnIGFuZCB0aGVuIGNhbGxzIGEgbWV0aG9kIHRo
YXQgcG93ZXJzDQp1cCB0aGUgc2hhcmVkIGF1ZGlvIGJsb2NrIG9ubHkgaWYgZXhhY3RseSBv
bmUgZmxhZyBpcyBzZXQ6DQoNCiDCoCBNZXRob2QgKF9QUzAsIDAsIE5vdFNlcmlhbGl6ZWQp
wqAgLy8gQUNQOyBBWkFMIHNldHMgTTI3OSBpbnN0ZWFkDQogwqAgew0KIMKgIMKgIMKgIE0y
NzggPSBPbmUNCiDCoCDCoCDCoCBNMjc2ICgpDQogwqAgfQ0KDQogwqAgTWV0aG9kIChNMjc2
LCAwLCBTZXJpYWxpemVkKQ0KIMKgIHsNCiDCoCDCoCDCoCBBY3F1aXJlIChNMjdFLCAweEZG
RkYpDQogwqAgwqAgwqAgSWYgKCEoTTI3OCBeIE0yNzkpKQ0KIMKgIMKgIMKgIHsNCiDCoCDC
oCDCoCDCoCDCoCBSZWxlYXNlIChNMjdFKQ0KIMKgIMKgIMKgIMKgIMKgIFJldHVybiAoWmVy
bykNCiDCoCDCoCDCoCB9DQoNCiDCoCDCoCDCoCAvLyBQb3dlciB1cCB0aGUgYXVkaW8gYmxv
Y2suDQogwqAgwqAgwqAgLi4uDQogwqAgfQ0KDQpUaGUgZmxhZ3MgYXJlIHNldCBvdXRzaWRl
IHRoZSBtdXRleCwgYW5kIE0yNzYgcnVucyBkZWJ1ZyBwcmludCBtZXRob2RzDQpiZWZvcmUg
dGhlIGNoZWNrLCBzbyB3aGVuIHRoZSBQTSBjb3JlIHJlc3VtZXMgYm90aCBmdW5jdGlvbnMg
aW4NCnBhcmFsbGVsLCBib3RoIF9QUzAgbWV0aG9kcyBjYW4gc2VlIGJvdGggZmxhZ3Mgc2V0
IGFuZCBza2lwIHRoZSBwb3dlcg0KdXAuIEFuIEFDUElDQSB0cmFjZSBvZiBhIGZhaWxpbmcg
cmVzdW1lIG9uIG15IGxhcHRvcCBzaG93cyBleGFjdGx5DQp0aGF0OiB0aGUgSERBIF9QUzAg
c2V0cyBpdHMgZmxhZyB3aGlsZSB0aGUgQUNQJ3MgTTI3NiBpcyBpbiB0aG9zZQ0KcHJpbnRz
LCBhbmQgdGhhdCBNMjc2IHRoZW4gc2VlcyBib3RoIGZsYWdzIHNldCBhbmQgcmV0dXJucyBl
YXJseS4NClNpbmNlIHRoZSBTU0RUIGlzIEFNRCdzIENQTSBjb2RlLCB0aGF0IHdvdWxkIGFs
c28gZXhwbGFpbiB3aHkgYm9hcmRzDQpmcm9tIGZvdXIgdmVuZG9ycyBhcmUgYWZmZWN0ZWQu
DQoNCkl0IGFsc28gZml0cyB0aGUgcmVwb3J0cyB3aGVyZSBwbV9hc3luYz0wIHdvcmtzIGFy
b3VuZCB0aGUgYnVnLiBJbg0KdGhvc2UsIHNuZF9wY2lfYWNwNnggaXMgYm91bmQsIHNvIGFj
cDZ4X2RlaW5pdCgpIHN0aWxsIGdhdGVzIHRoZSBjbG9jaw0Kb24gZXZlcnkgc3VzcGVuZCwg
YnV0IHRoZSB0d28gZnVuY3Rpb25zIHJlc3VtZSBvbmUgYWZ0ZXIgdGhlIG90aGVyOg0KDQot
IE1FQ0hSRVZPIEpJQU9MT05HLCB0aGUgYm9hcmQgZmFtaWx5IHlvdSB0ZXN0ZWQgb246DQpo
dHRwczovL2dpdGh1Yi5jb20vQ2FjaHlPUy9saW51eC1jYWNoeW9zL2lzc3Vlcy85NTAjaXNz
dWVjb21tZW50LTU5NzMwNzQxNzUNCi0gSFAgT01FTiAxNi1hcDB4eHg6DQpodHRwczovL2dp
dGh1Yi5jb20vQ2FjaHlPUy9saW51eC1jYWNoeW9zL2lzc3Vlcy85NTAjaXNzdWVjb21tZW50
LTc0MzIxNTE2OTcNCi0gTXkgQVNVUywgd2hlcmUga2VlcGluZyBqdXN0IHRoZSBBQ1AgYW5k
IEhEQSBmdW5jdGlvbnMgc3luY2hyb25vdXMgaXMNCiDCoCBlbm91Z2ggYXMgd2VsbC4gVGhh
dCdzIHdoYXQgdGhlIFBDSSBxdWlyayBkb2VzLg0KDQpBcyB5b3VyIHRlc3Rpbmcgc2hvd3Ms
IG5vdCBiaW5kaW5nIHRoZSBBQ1AgYXZvaWRzIHRoZSBidWcgb24gYm9hcmRzDQp3aXRob3V0
IGEgRE1JQywgcHJvYmFibHkgaW5jbHVkaW5nIG1pbmUuIEJ1dCBib2FyZHMgaW4gdGhlIERN
SUMgbGlzdA0KYXJlIGFmZmVjdGVkIHRvbzogdGhlIEhQIE9NRU4gMTYtYXAweHh4IGFib3Zl
LCBhbmQgdGhlIE1TSSBSYWlkZXIgQTE4DQpIWCBBOVdKRywgd2hlcmUgRGF2aWQgc2VlcyBp
dCBvbiB0aGUgbGF0ZXN0IEJJT1M6DQoNCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8y
MDI2MTExMDEyNTAyNS4yNzUzODYxLTEtZGF2aWQuZ2x1c2hrb3ZAc250aXEuY29tLw0KDQpU
aGlzIHNlcmllcyBrZWVwcyB0aGUgQUNQIGJvdW5kIG9uIHRob3NlLCBzbyB0aGV5IG5lZWQg
dGhlIFBDSSBxdWlyaw0KZWl0aGVyIHdheSwgYW5kIHRoZSB0d28gY2hhbmdlcyBkb24ndCBj
b25mbGljdC4NCg0KT25lIGRhdGEgcG9pbnQgZm9yIHBhdGNoIDQ6IHRoZSBvd25lciBvZiB0
aGF0IEhQIHJlcG9ydHMgdGhhdA0KYmxhY2tsaXN0aW5nIHNuZF9wY2lfYWNwNngsIHdoaWNo
IGFsc28gbGVhdmVzIHRoZSBBQ1Agd2l0aG91dCBhIGRyaXZlciwNCmNhdXNlZCBoYXJkIHBv
d2VyLW9mZnMgd2l0aGluIHR3byBtaW51dGVzIG9mIGJvb3QgKHNhbWUgY29tbWVudCkuDQoN
ClZpamVuZGFyLCBNYXJpbzogd291bGQgQU1EIGJlIE9LIHdpdGggdGhlIFBDSSBxdWlyaz8g
SXQgY292ZXJzIGV2ZXJ5DQpib2FyZCB3aXRoIGEgcmV2IDB4NjIgQUNQLCBpbmNsdWRpbmcg
dGhvc2UgdGhpcyBzZXJpZXMgY2FuJ3QuIEkndmUNCmFkZGVkIEJqb3JuIGFuZCBsaW51eC1w
Y2ksIHNpbmNlIHRoZSBxdWlyayBpcyBzdGlsbCBwZW5kaW5nIHRoZXJlLg0KDQpUaGFua3Ms
DQpEaW9nbw0K

--------------wPQmGz5lm4UUbkR0kEqWMHgL--

--------------lyCgxBdWHGbg06m6zSqkEtJR
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEE85oHCWXU2i7ehQp93pPwU2yxodUFAmsYekUFAwAAAAAACgkQ3pPwU2yxodWF
Sg//T0nxAstnw00gG0ewxB4iHoF6KDFz4F/6kIbhkBjgn8KWHTU81gpxFDQIU4p/hVz7g0mgtGlW
3qIaJBBdZvpwyrRUddwYzNwHKdJmHoJ3tegIJV1GrmXXpF/58+kB/hiaUcegaVH7whkyy8TcnKif
UVC2zSGv9Z1pCfzy6PrYmKh4EEqwGOtjbstzE++q31ANkvc/MAj5U22MvTAa0jgS8L0FdoS3H7AI
TfQVwjX3sPAsr8twMyHnrBdGVX8Bnx5mP2US7Tkib5k6IQHSXmL5dGaO03PM3/EK83OqSNUoRrh4
CDWB3i4P4jZtw2WDTB4L9miQYabTJCrYEhTnkplbzzqy5BN8tcTfprv6YS5OPuoYXj7AF2ZlwzAf
TL0Dyks1K4Fb94LYN1OwJXFl7kxz/MTByv0XrkvHCgbX6qTuT2iNG7Ya5lap4m3rjS9AQX1cUPJ6
doHy9y8sI1h1njr5Yd0sVqjIKYPyDjYAuw8Y0xdeIDaAb0jJ5gyN113e1yrFrAuqR/dbyypSqwAX
EmiY4IfELP10N9QVHiK/NP44h/fj4CpFV/SA2MU9E4ubgdqvLLI2I2GxnXvYAtfpfQ8Pj8201ZnQ
gw5UA79ZPGeYrLc0HOWI34eMdmOPiWrOwvKQHeTPXmJZiKJrMLqOcSFGOvjBHUv4dTqs6sUkdODK
iqs=
=1pDE
-----END PGP SIGNATURE-----

--------------lyCgxBdWHGbg06m6zSqkEtJR--
