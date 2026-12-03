Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259018;
	b=uLucoLlciWDtepMNVxPSHv98Fijxvd1pjBA4nevBLzVWS1iGe22qrNybzqLxMLvcse4p
	 OWHZeVbTigulGgf8yIxfMWENYW2q2kY733orhz4xXC55f6l/DUDJ9LcLJPu8JBeYRPLia
	 w5Cf4zDZTHbJBmkRkNYyP5t/GZK3w/B7NNpzGN1wh7RL5VKpICFNiVYWqPUR7wElcO7zN
	 GLbtUwvILCPdSY5sG7to9dLZ3XLG13x7xDMMS+BcKUTbw1MSAttLc8Yq8jmC72qmjuNn1
	 NwTzkSYYXeY4cAkpLOTODfkj6IjyvjqOHCbF2jXT+oGU0Q0I1ynkq7y6ajoR53Ub54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RTHQ7TixelYbuSSWmuL5OJpjGbTufrZ0tCp/oJ0MVUo=;
	b=ZByebrk3RyR3vHAUielHXJ2iOWVhGplpnMHvKP8cvJr58xI7yGEgFyL7eHURiXxXptQh
	 L1kGOje3J6UfkcwOwjon7AcqhvWoKVitFeWgYkQ9wVzCMOik6wpa4nOeNW5+soFTPcKOM
	 r9j0w8i6U62CqkMV7veOVCcR1E4Xcxut5gkMe8ZYxKB8TQabN/21Mk8S8kNwxifqthtHL
	 Q/Pacswx8W1q1kSDZCtHctreyAi7jEQwI5tqCxlb2S12sVAHFMY7R6EepKkzqfIiG88wz
	 Wflg1ZjP72Hpc0ZLYj1VWKXV2+8nXH+3V/bq0sSkNOQ1NvbVXwfDenamUQyieFTA+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGTClqXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79CD606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 00:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGTClqXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3943B1F00893;
	Thu,  3 Dec 2026 00:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259018;
	bh=RTHQ7TixelYbuSSWmuL5OJpjGbTufrZ0tCp/oJ0MVUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cGTClqXUSA/SD3+j0Jl4Tyy8ocHjdMBj58GcbewTSP02y3SmHJVsAg+h0o1aTQ5vA
	 XHpNtNwTBTwb6jTTamMeIPEM3aImFgEL0wjQGrXmD/wDF1X0xLvjnd2Vw9hzClbf9/
	 nieOzrZ4rErM3JBcoC3AK7o4gz1+vC62E0XyY/gG/z/QVx7xJ0mnkCjDerxBt+XtNG
	 fGFPt3iEyOjMn6PVGDeScex3LSKQ7VgeHwoul2uyeH3fQfMJNri7saKSQ8jDlmaiyj
	 Oq651BeUXTj1GWhku/HYAFMIY+kv9hAnM5TGzRqNozHu0wUt+PR785sd55q3I4r3uG
	 PfAP/xeIYk8dw==
Message-ID: <sashiko-outbox-246878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 0/3] PCI: Allow a device more time for its link to
 return after a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brett Creeley" <brett.creeley@amd.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
References: <20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:50:17 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-b4-pci-lin=
k-up-timeout-v1-0-04fba0824d63@amd.com
