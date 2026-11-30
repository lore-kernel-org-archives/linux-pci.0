Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057090;
	b=lPFEHVi/WS4DolfrGdL7p4h/uA3lAJf8J29qMqhOSi3hzzgWKjnZEjyQUMj3T33uFMgw
	 NcoT2ox0gnFxwubtYp6wc/dSAMZIfTIBUgSNX5/l/JVFO1vSfm4CUhB2oBr/iJAF4beYl
	 aLINvO+v76NHErNpZiLN8TONbNSDVt1E/j2ihZBomt6wkunjWkqF5wV6fK2g/jBeFGTnp
	 VCMzS7e778OOxFd7/Jqpd/0nRNUXoYElrkjkKz29gQqug3k+wjOFa37md6Oc/3kCwn7OV
	 jezh/eWJ29eKzdo7KpmniDkifSfcsUk64yCYR4054+stqPstSEHiSDe/wD3Y2xZFw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057090;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BkejZQRh04qP2Gc/z8l/0DasV7pGhHiD6C3/9ovyo88=;
	b=IwgvWLEgHhdkQfgxEuJ7560VRn0GFe9jh3ElWbPwdD1u5u10p11ChH20F7CyI+nIYFS1
	 ZBVHESqowVvc/A2U42dPm4nLX3N4TuDMryz1ttFegORsOOagDqEP92xvm6Ub+JZa/3A5k
	 leok+HF3dbhrk7PgBTp7HqF93CIWj48JEUukEiaCbyFqgfTOcnLRSYftFPZvHwyHJ6RyY
	 wbsfsAlMOHJyjqMTYZqJXQkrBnq+EDckeorMY92Chg+p+z3pzoAEYdUYkmJQTwaulaZaS
	 sihNvEtc4IkILKx9atMQ6a8bWR3ADt8DsXE4wxU9VZ84JoLAEnrpKZsYuo3nV7sd5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUZzn1uu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8DF606A327;
	Mon, 30 Nov 2026 16:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUZzn1uu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A21A1F008A0;
	Mon, 30 Nov 2026 16:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057089;
	bh=BkejZQRh04qP2Gc/z8l/0DasV7pGhHiD6C3/9ovyo88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oUZzn1uuQBVk/DKqkBsZjGMpK5Jn+A9oPxnajKBwBaIuhxzMD2Tr9WuqZzj1QSib/
	 PeBcUd4NoWU2eu9RwKwOWbyP3RoDpujHXQ/rplNr2yH/VsPVP/CGMaN7XibcMaP0dO
	 nGO9w7P1mZCPs3v+YsgqLoIVCff6Iv8o+oiMD8JzQgUycnJfYaiNGxZ+InBCldHtEo
	 hZ5pv2KtedprCLHdc5jHGp7vphnB2mDouEnIrUG2siP8mrESldsQlytyA3QDJvHVY/
	 LghcSnc3KlXnc6IhHWazYXb2OWuvGur1nfsDL8WKtTM/IDn+lPGJx/H+JC43lPVuY/
	 5VvD/dpyMFRgQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id F210C1980047;
	Mon, 30 Nov 2026 11:44:46 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:44:46 -0500
X-ME-Sender: <xms:_qcNa1VvaAqKJfmZBIpKhG1031z5MozejRVUllK6WBQHJg70_tmNoA>
    <xme:_qcNaxiEHuRsrYH11hoH-T5Ma4tKjt7IVohhNUREz0Mfkg55h4r9xih8WfVhLI6Uk
    s7-2DFSs_oTt0Dgc0S09FXVC4k4WqNlXGZBfDbIgYZOcEpo3VuGfvI>
X-ME-Received: <xmr:_qcNa3hqreTqOYvm9MVlYpcTiIMCaTOR4Xa_nKLM-VhU0GE_AH1FJg3JVLOSu6S4mK4R>
X-ME-Proxy-Cause: dmFkZTFjr0NqZGgqBYRmsmyBDL4rMmyhLcENZldHtvPJdzsWbrWFq2lEyMmBPmTU5ga+Oi
    24tKKtvnfi4TCE52+U/LSJopEajF0De3mtIKhW/GjXOaiumqWo6QOMmClAS9cglhU7taf5
    rmzgeqi5xUjNd8DKEr6SawDfgj2jVC2uSmcmVRW5k/MXgTf/DFoYKe2hr2x66BGui8KfGd
    ke10huYtj8p7Bqz5aTVv1OfNvG1RL/JRnbDgECDYyLbzl88L1FtxEUUSGrTQ5kxVychn4G
    E2B68rlZ3LQnDRCQCnwZCrcV7PG2gTNHBg6LHUxboWMXjIFu0sOLIvoH9OYDKTmMI4taSW
    cU1SX16SU2NOLZFWj+3ACwmxOnWXjsyXfaY8iX3KkieSkybthxl9W1JjRgOGWOygng1Ab4
    XJf78PB+3UvOnFS2BSZ4ycdtgVDz6ZgE+xqdxVwirqDl6ESX6y5mM9zbA41lAnAC30rEwH
    TgqowSC64VCMV39A4PWXdLj5zaDeKaGCNjFxTxAmxsxDKemUFUWyXYoYaaeKJstwi3MB0y
    67wv1bVdKEyagyRPT4d4AhwGrzNsp0PJ6LvORljQmZ0cSzpN2xiem07q1gExj8jB4B/vH7
    xXapU5GqYUxMc6vRcdEWpxlNAm695GDU8YpI0vVr4GKLwq2tzg91JUz5gNWw
X-ME-Proxy: <xmx:_qcNa-v9w4Rg7yDI3XsQGKfiXhj5M_NluSzLQN2uM-KlR3jtS6YRkg>
    <xmx:_qcNa9vx94hQVOKxo7BHWg2nZdVx-mxSXsSAHM5RCHjhwKMvtV1bvw>
    <xmx:_qcNa_NX6ZH-S323zWYWJsp50qJWFU-xxYBpAR_FMsTwfjsU7EG9OQ>
    <xmx:_qcNa_fjAd5XOFAnB2YhbGBOWZGjEshzSNXoFrtAExhXEC5stmiaqA>
    <xmx:_qcNa2mRbPWy0vlf7h6r7WDofv5seqP0O3OEyJEsuRCGcmCfgC0Rlu0a>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:44:43 -0500 (EST)
Message-ID: <12dee214-b9f0-4dc6-b8e5-cf48b947a725@kernel.org>
Date: Mon, 30 Nov 2026 17:44:42 +0100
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
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
To: Gary Guo <gary@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov
 <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 rust-for-linux@vger.kernel.org, linux-pci@vger.kernel.org,
 Gary Guo <gary@garyguo.net>
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 3:18 PM, Gary Guo wrote:
> From: Gary Guo <gary@garyguo.net>
> 
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
> 
> Signed-off-by: Gary Guo <gary@garyguo.net>
Acked-by: Danilo Krummrich <dakr@kernel.org>
