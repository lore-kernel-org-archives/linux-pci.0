Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069450;
	b=4LYsCuWYiPsryZC1f/vwgJjuuXnYO+QWqmv7KZidldcNKpDCfXN1B2Gk7PuwHfexcJX3
	 vWQRjt0GYfm5V+Jg0siWFpLah/wb3S+NtAQLiQlPRsug6oZekZ2fx24gGEtM26PLpYrif
	 1nFf5xx6yjazEf10gjcCd3VS76JOSdp36SN5epDOEXZ1q2PAZGYkGDEvSNLp6E9Sl1xxF
	 Li5yhU55spLK+6Mpa2m1nF2YxbnPqjm2DDS4P2uzhOtnh34t2cyIGHMiorik4z/nL+6/2
	 3D4EDNwQuEsOZRzWleJ4fTdKE4Acu45g99Y0Hgy9lNjP6SNa+OC61o1YRIDmWtxDltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069450;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3EjJ7XUDmojpNWxSNTI49A1tLrqWxKVj+BzZ8OECnF4=;
	b=sbxndWbg4idfCnAldhOVYl39HSL5gMjlv6+reqMyTm1lt5sjqJAkxbrxCnUZdOZuEuue
	 ImQh0ZhJbth+7QnJ5IEumjCdfu4sE/9h3uR7RcqDzWMtB3CqXsUqgUHqLMJqSWoSLBzg5
	 AGsC8I8r6i15H4qrvwxrYZB4ROW31oTLIQ6E1ZKcMGufNuMkrtvy4Is5NK8XdmVeZ2EIl
	 IvE87dGTTU1ASOjkKo0JowwqZBHT03PGQEtDqVE3bOS+n5F7v7CkzWsdTtQPntmOYyFsX
	 swfADWW4ERKJlycny8nUZBqHGfpTnVbynNGDhTelcQUgtYew0UX8v4BzHkJWbxpf1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaE7oNqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67763606A31A;
	Wed, 23 Dec 2026 23:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaE7oNqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8B81F000D9;
	Wed, 23 Dec 2026 23:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069450;
	bh=3EjJ7XUDmojpNWxSNTI49A1tLrqWxKVj+BzZ8OECnF4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FaE7oNqIJZoIeS4zYz/C9bEg2alH/NgFKfTHURc8ISb1Ru13M3sIdV4I9/8a8MVBE
	 ld4ZG+T1MMmF0B5NcI6z31nOpP+vO6sfGvytrhPg/0bpLSBssNbMzb5hvk1GrMqxN5
	 slFXNMoEbi5orqOb9RzbDZc+Ey1usAWCwJ2fqyH9Wn2iGaC8eMWwNptqCAiaABon4N
	 cJFYNxTpnHIQtwDd1PGBKpEla2tijNASmVkZVE0Vh2aaCF1Po+s/JvGlF9hJcscOEA
	 bsnRt7Tt0vqtldlARWfN267YC/BaiDAeLjn9qWrFfPlLxlCUYFMTg69atA6Bdq5c/x
	 02VEwDqT6ArFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 330523808236;
	Wed, 23 Dec 2026 23:44:10 +0000 (UTC)
Subject: Re: [GIT PULL] PCI changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223210358.GA4064065@bhelgaas>
References: <20261223210358.GA4064065@bhelgaas>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223210358.GA4064065@bhelgaas>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.5-changes
X-PR-Tracked-Commit-Id: 071015ee3d5a98e7b89bbce76b6c5fc854d38f43
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
Message-Id: <179806944862.2043122.16794645128262576500.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:44:08 +0000
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Manivannan Sadhasivam <mani@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 15:03:58 -0600:

> git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.5-changes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/82b2a2eebcde98efd5791b269cb9b037b57da4f9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
