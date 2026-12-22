Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915743;
	b=BYILRTlfecI33zoa7o16eBffV8vLjnKE24i2+nNRtJhO5tGFZcTTVuCSttIMy4PsMUUL
	 ueHkFpsBVwlloP/MLjvqSMgUU8dLxjRGr9HH5EJ6HWURu+zKFuMTGVZhnTdsXUWIuMEsh
	 5G2fRo9euYCp8hEOGz63y8BOs3z+Pqv73fANH2ENkxLZuX5SqbmYbyypeUGceUMdoEYtt
	 kCqy3aCCFWQ3uYdNmUgrYqCeRtG5fbn0LZ/B0YbaGGCJXM5kRY2MtFFD2ZcZyeNFKo4xZ
	 jN4WCPSs3hG+uOJo7zJ1W9hozqiw2eE/04C07MPlYG8rwef4xRChPrESL/BF8TlK1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cyPEpgRIGSwGL8rOdbqrgmyU3igr/9RLJp5zBbh1QQE=;
	b=pR485Zlsq4EPAzsmVKabdqS/n8jUPt5COtkXP2PKBdMfJ2LsL/V1y75qfWIKzIQZZnRi
	 YdTVFQ/LqFS9kGFSmP+seIBblo9HLb0egBCoCD9oTKNX8cyQUYHsAQ+NrYlQqYkRZTail
	 /BWm/DZBQpHapd7kVfok2JkngcTOUDkOrAb7kOkmRHVw0gZTi9wcQjp3ddEecd+d1Bc06
	 YHVtuomySNIAfbVsbWGYAOJ4+YQofWc1IYOdpOvIWKH5ciH/Tsm/J2YV4J2TAigWnHxMJ
	 EOncCa8MU6ieZoZyP9t4UHcBr9q+VzM+dQv/ctFmUuTGc/LPTYWGL4o3+T9S8ZtlWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt0Ydm4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6396606A338
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 05:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt0Ydm4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF4C1F000D9;
	Tue, 22 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915742;
	bh=cyPEpgRIGSwGL8rOdbqrgmyU3igr/9RLJp5zBbh1QQE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qt0Ydm4jDJyX/8md8VxmzfHljtdGnPKfMJsl5CwlpFsTUTBPPbgGb7FueYwyoGU7r
	 bgzOhNlA0WBB4VKTpN9nPj157PB73iWevM9A2hQs9B7W6N7rUNh7uHVB2ECLWgttfp
	 4TId51j2EZXF1BDdOAvDNFQdidYSAk0oTVklz/hC/pOobbpb1t4RIe9skE6f4/CZxY
	 qgkLeaQxtk9umBxl95a/8rzDmBAFocV6iOmfmpOU3bp2M23vGHs9oLqXyQNeWif59L
	 7FUlVscm7BzJEt8kl8Rdvip8eynNFTcSVMIl1lEF9K3+n50VbIOQdKXOA92WZ6JErG
	 wDNwXwQ9onqIA==
Message-ID: <sashiko-outbox-283774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] PCI: Avoid accessing unresponsive devices during
 capability search and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
References: <cover.1797914708.git.rathodpriyank@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:02:22 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3 and 6: no issues found.
- Patch 4 ("PCI/PM: Check for disconnect before platform power-up"): 1
  potential issue (1 Medium)
- Patch 5 ("PCI/PM: Skip restoring config state after failed pow..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797914708.gi=
t.rathodpriyank@google.com
