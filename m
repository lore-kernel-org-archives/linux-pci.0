Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021112;
	b=Adp+sKu4BYbvtYBSHigB9hfulxMqZweuuz6KuP22ZvLZrV133Mi86StOEdPS7FQPX/nU
	 4lAVq27WkFqRnCS4SQgjsLvXve24qlxkzW7q+qW2chruHA66tyER7oo/KpcoSXRGul0vz
	 7/C3cfaGKlh2YFnzHLVvHQLH5OaT7NXHyQ9UAiej61o/LNrVw1PN2kErWpRdFIp8SivuA
	 ftsNZRDgdtl+weZKK4iAkrRVUWyFevhdLZBQ766kVjaNCLweYI1hakZb//TxCaBl7bYl+
	 CCVKJH1SO9NplCR96YNNa98N0EdNSReR17NUNAgs+d0HGyO7eCixBNVPmejTziR8+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sU+EEecXOMcsuohhKzTGH1AmLKZwbrmCGxWMllZEe5k=;
	b=rM1QYOjyzrXbmZy9YZjSUJjGVfaLmyVX0Ol4+AaDbwBWl0hs1VaO35ttJpJO4inZWau0
	 nNx7iLCRNxlTRX1hufJDvl0C/p9IHcUqGGRTkMp+Qh8jaKu0UzGnBCZ+bikH4UlmhAUAH
	 TPq+2r17FoNshmTXPEGdyWQK55Hl88KV6ULtH4ReMNKexYaGQ/4x6OBBWpq3yLeWWdej6
	 mPQ3HuHKUWib8ziwvsH7PznQNn/YCUrRht+dpwqv29AKR2dkdHke5eNSMkyHghSIE0f3X
	 IdilEus+9E1gNP8YWm7N99gZpKRiNFXFx40NGTUsxLdW+Si2AxHT/xgPVBAUdgnKLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frdo6CzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74A2606A325
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frdo6CzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5821F00897;
	Mon, 30 Nov 2026 06:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796021112;
	bh=sU+EEecXOMcsuohhKzTGH1AmLKZwbrmCGxWMllZEe5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Frdo6CzA/82astpKYB0xIXcfdaXvzrHfY0xsGbknWS6Zevm/TzVKOCx22jUhP+gby
	 avTxd2pLE2Zw11zFvzWY/4UuJI3EtcjHBk1nW8z62tNmtdZAV0kNXONCfZ3P1JqKfm
	 KgH7WYCbq8ADsTsxAFmPX/aJhc1sjknG4PeUFDFJFLxsqXC1Yktd+n9HoQn1t4Dz27
	 1ja2d1J3oND7/bznQ4FvwovhKEopfnfM4Y1lN7xX0+ySWT3plcq5bEIdRBr+mY00ww
	 PZ0AT9hYjuf6d35sDSqlLwUfQdETSXd7SFgg30IZ/Mo6QbG9R8DPTPyVzW6TbDWwwO
	 R+lfSi2+V0fVg==
Message-ID: <sashiko-outbox-240525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/8] phy: core: Add phy bulk helpers support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Inochi Amaoto" <inochiama@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:45:11 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130063607.2948=
23-1-inochiama@gmail.com
